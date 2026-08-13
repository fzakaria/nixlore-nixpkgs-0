From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Thu, 13 Aug 2026 08:22:14 +0000
Message-ID: <551820.rc3773639549@nixpkgs.nixlore.dev>
In-Reply-To: <551820.rc3773351972@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev> <551820.rc3773351972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#discussion_r3773639549
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch b/pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch
> @@ -0,0 +1,32 @@
> [...]
> ++        }
> ++      };
> ++      const nppp = process.env.NIXPKGS_PRETTIER_PLUGINS_PATH;
> ++      if (nppp && isDirectory(nppp)) {
> ++        return importFromDirectory(name, nppp);
> ++      }
> ++    } catch {
> ++      // nothing

What do you mean by all other errors? This is only catching for `importFromDirectory` specifically for nixpkgs only plugin loading.

If it doesn't work it doesn't work and prettier continues as it originally did.

That's exactly the same as what the original code does except it actually has a backup action to take inside the catch.

Before: 

```js
/**
@param {string | URL} name
@param {string} cwd
*/
async function importPlugin(name, cwd) {
  if (isUrl(name)) {
    // @ts-expect-error -- Pass `URL` to `import()` works too
    return import(name);
  }

  if (path.isAbsolute(name)) {
    return import(pathToFileURL(name).href);
  }

  try {
    // try local files
    return await import(pathToFileURL(path.resolve(name)).href);
  } catch {
    // try node modules
    return importFromDirectory(name, cwd);
  }
}
```

```
tries to load local files
          │
    ┌─────┴─────┐
    │           │
 success      fails
    │           │
    ▼           ▼
 returns    tries importFromDirectory
            of node_modules in cwd
                      │
                ┌─────┴─────┐
                │           │
             success      fails
                │           │
                ▼           ▼
              works     crashes the
                         program
```

After the patch:

```diff
@@ -1,61 +1,78 @@
+import fs from "node:fs";
 import path from "node:path";
 ...
 
 /**
 @param {string | URL} name
 @param {string} cwd
 */
 async function importPlugin(name, cwd) {
   if (isUrl(name)) {
     // @ts-expect-error -- Pass `URL` to `import()` works too
     return import(name);
   }
 
   if (path.isAbsolute(name)) {
     return import(pathToFileURL(name).href);
   }
 
   try {
+    // try load plugins we provide from nixpkgs
+    try {
+      const isDirectory = (path) => {
+        try {
+          return fs.statSync(path).isDirectory();
+        } catch {
+          return false;
+        }
+      };
+      const nppp = process.env.NIXPKGS_PRETTIER_PLUGINS_PATH;
+      if (nppp && isDirectory(nppp)) {
+        return importFromDirectory(name, nppp);
+      }
+    } catch {
+      // nothing
+    }
     // try local files
     return await import(pathToFileURL(path.resolve(name)).href);
   } catch {
     // try node modules
     return importFromDirectory(name, cwd);
   }
 }
```

```
tries importFromDirectory of node_modules
in NIXPKGS_PRETTIER_PLUGINS_PATH
          │
    ┌─────┴─────┐
    │           │
 success      fails
    │           │
    ▼           ▼
 returns    tries to load local files
                     │
               ┌─────┴─────┐
               │           │
            success      fails
               │           │
               ▼           ▼
            returns    tries importFromDirectory
                       of node_modules in cwd
                                  │
                            ┌─────┴─────┐
                            │           │
                         success      fails
                            │           │
                            ▼           ▼
                          works     crashes the
                                     program
```

This change if it fails in any way to load from `NIXPKGS_PRETTIER_PLUGINS_PATH` (which it shouldn't based on how we wrap prettier) the program will just continue as normal.

There's no need to take any action.
I could try and separate out cases where "importFromDirectory of node_modules in NIXPKGS_PRETTIER_PLUGINS_PATH" fails because we've provided `NIXPKGS_PRETTIER_PLUGINS_PATH` wrong but the original function doesn't make any distinctions, it's the final branch in the tree so it intentionally crashes if it couldn't find the plugin.
I'm not also going to adjust `importFromDirectory` to only sometimes crash as intended.

Also there's no point adjusting the structure of the function more as it'll make the patch harder to maintain/apply cleanly.
