From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarnConfigHook: Couldn't find the binary git
Date: Mon, 02 Feb 2026 21:39:47 +0000
Message-ID: <483500.c3837522690@nixpkgs.nixlore.dev>
In-Reply-To: <483500@nixpkgs.nixlore.dev>
References: <483500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483500#issuecomment-3837522690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I found out (again, in the `graphest` example at https://github.com/NixOS/nixpkgs/pull/444217 ), that this is the only `git+` prefixed URL in `${graphest.src}/yarn.lock`:

```
"@electron/node-gyp@git+https://github.com/electron/node-gyp.git#06b29aafb7708acef8b3669835c8a7857ebc92d2":
  version "10.2.0-electron.1"
  resolved "git+https://github.com/electron/node-gyp.git#06b29aafb7708acef8b3669835c8a7857ebc92d2"
  dependencies:
    env-paths "^2.2.0"
    exponential-backoff "^3.1.1"
    glob "^8.1.0"
    graceful-fs "^4.2.6"
    make-fetch-happen "^10.2.1"
    nopt "^6.0.0"
    proc-log "^2.0.1"
    semver "^7.3.5"
    tar "^6.2.1"
    which "^2.0.2"
```

And it is being downloaded just fine according to:

```sh
nix log -Lf. graphest.yarnOfflineCache | grep 'git+'
```

Also indeed adding `git` to `graphest.nativeBuildInputs` causes:

```
Executing yarnConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/ac2334axxa0267xdyiikl5vjxdrfw0sf-offline/yarn.lock
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/ac2334axxa0267xdyiikl5vjxdrfw0sf-offline".
Done in 0.03s.
yarn install v1.22.22
[1/4] Resolving packages...
(node:67) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
error Command failed.
Exit code: 128
Command: git
Arguments: ls-remote --tags --heads https://github.com/electron/node-gyp
Directory: /build/source
Output:
fatal: unable to access 'https://github.com/electron/node-gyp/': Could not resolve host: github.com
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
```

Which is peculiar since this dependency is supposed to be included in `graphest.yarnOfflineCache`...

----

However I'm happy to report that the following upstream commit fixes this:

https://github.com/unageek/graphest/commit/2bcb478acd40a1174606e51f4affeca56446c9f6

And `graphest` built fine for me when using this patch:

```diff
diff --git i/pkgs/by-name/gr/graphest/package.nix w/pkgs/by-name/gr/graphest/package.nix
index 07a7590c1266..bd20525af574 100644
--- i/pkgs/by-name/gr/graphest/package.nix
+++ w/pkgs/by-name/gr/graphest/package.nix
@@ -29,12 +29,12 @@ let
     withBlas = true; # Some functions used by Graphest require BLAS
   };
 
-  version = "1.8.2";
+  version = "1.8.2-unstable-2026-01-22";
   src = fetchFromGitHub {
     owner = "unageek";
     repo = "graphest";
-    tag = "v${version}";
-    hash = "sha256-cFcakTi2SRogz3pge4gxhfowjNwhS1G3QT32N7MFIdw=";
+    rev = "2bcb478acd40a1174606e51f4affeca56446c9f6";
+    hash = "sha256-+onb21xb8nhEKIL/B8sNufWaPVhABnpU3uIyRn4ISWQ=";
   };
 
   meta = {
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-3lh1yx2wJyYKkSGx1zMzHBdAZzMj+k0VcKBa4Mf8DAU=";
+    hash = "sha256-krpJflsoUPIzhdtyQu3WmapM4C63adwOq2Q6inUa3Xk=";
   };
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
 
```

It'd be nice though if we had understood what makes `fetchYarnDeps` not fetch that `git+` dependency properly... I updated the top-level comment with slightly more info after this discovery.
