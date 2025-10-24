From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no by-name overwrites
Date: Fri, 24 Oct 2025 09:41:35 +0000
Message-ID: <454525.c3442169249@nixpkgs.nixlore.dev>
In-Reply-To: <454525@nixpkgs.nixlore.dev>
References: <454525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454525#issuecomment-3442169249
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want to show the `builtins.unsafeGetAttrPos` of both _definitions_, aka the line in `all-packages.nix` and... exactly: the other one most likely doesn't have one, because it is in by-name.

Showing the position of the definition in `all-packages.nix` is trivial:

```diff
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 12d3b9315e9a..f9daeb4202f0 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -190,7 +190,18 @@ let
       conflictingAttrs = lib.intersectAttrs res super;
     in
     assert lib.assertMsg (conflictingAttrs == { })
-      "The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: ${lib.concatStringsSep ", " (lib.attrNames conflictingAttrs)}";
+      "The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: ${
+        lib.concatMapStrings (
+          name:
+          let
+            pos = builtins.unsafeGetAttrPos name res;
+          in
+          "\n- ${name}"
+          + lib.optionalString (
+            pos.file or null == toString ./all-packages.nix
+          ) " (line ${toString pos.line})"
+        ) (lib.attrNames conflictingAttrs)
+      }";
     res;
 
   aliases = self: super: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib self super);
```

(The `optionalString (pos.file or null == toString ./all-packages.nix)` in that patch is just belts-and-braces and probably unnecessary; the position should _always_ eval to a position in `all-packages.nix` if it's present in `conflictingAttrs`)

We can also manually look for an attr definition elsewhere, but you're right that in the typical by-name we won't find one:

```diff
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index f9daeb4202f0..a220ed14d997 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -194,12 +194,16 @@ let
         lib.concatMapStrings (
           name:
           let
+            prevPos = builtins.unsafeGetAttrPos name super;
             pos = builtins.unsafeGetAttrPos name res;
           in
           "\n- ${name}"
           + lib.optionalString (
             pos.file or null == toString ./all-packages.nix
           ) " (line ${toString pos.line})"
+          +
+            lib.optionalString (prevPos != null)
+              " also defined at ${lib.removePrefix "${toString ../../.}/" prevPos.file}:${toString prevPos.line}"
         ) (lib.attrNames conflictingAttrs)
       }";
     res;
```

Currently, this doesn't match anything.

One thing worth considering is the formatting. Should we put the line number at the start so that the list is more readable?

```
       error: The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`:
       - aegisub (line 1001)
       - akkoma (line 986)
       - akkoma-admin-fe (line 997)
       - alsa-utils (line 9918)
       - aquamarine (line 2047)
       - armips (line 4428)
       - art (line 13207)
       - atf (line 8892)
```
vs
```
       error: The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`:
       - L1001: aegisub
       - L986: akkoma
       - L997: akkoma-admin-fe
       - L9918: alsa-utils
       - L2047: aquamarine
       - L4428: armips
       - L13207: art
```

And then, should we consider sorting by line-number instead of by attr name?
