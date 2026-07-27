From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] seafile-server: init at 13.0.28 and add NixOS module
Date: Mon, 27 Jul 2026 15:44:59 +0000
Message-ID: <523494.c5093487156@nixpkgs.nixlore.dev>
In-Reply-To: <523494@nixpkgs.nixlore.dev>
References: <523494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523494#issuecomment-5093487156
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugged this with Claude; looks like there are various small issues blocking the build:

1. The `fetchpatch` hash is wrong. It _is_ what you get from running this command:

   ```sh
   nix store prefetch-file https://github.com/haiwen/seafile-server/commit/a04c027917c0f5efbb12bec563ec5469c7d3eb86.patch
   ```
   But `fetchpatch` actually strips some stuff from the patch before hashing it:

   https://github.com/NixOS/nixpkgs/blob/445681e1dc83689cdfa84c5552d78627a9bac497/pkgs/build-support/fetchpatch/default.nix#L66-L80

2. The [vendored `oniguruma` in `libevhtp`](https://github.com/haiwen/libevhtp/tree/18c649203f009ef1d77d6f8301eba09af3777adf/oniguruma) fails to compile with GCC's current default `-std=gnu23`.

3. As of recently, Nixpkgs' default `python3` is 3.14, which doesn't support `future`:

   https://github.com/NixOS/nixpkgs/blob/445681e1dc83689cdfa84c5552d78627a9bac497/pkgs/development/python-modules/future/default.nix#L17

4. Python 3.14 gives [more deprecation warnings](https://github.com/python/cpython/blob/v3.14.6/Lib/pathlib/__init__.py#L528-L533) than 3.14 did, causing `seahub`'s `test_schema_resource_access` and `test_wrong_includes_and_imports` to fail since they count warnings raised.

5. `djangosaml2` is currently just broken. Nixpkgs sets `version = "1.11.1-1"`:

   https://github.com/NixOS/nixpkgs/blob/445681e1dc83689cdfa84c5552d78627a9bac497/pkgs/development/python-modules/djangosaml2/default.nix#L13-L19

   But this fails `pythonMetadataCheckPhase` because [`setup.py` at that patch still says `version="1.11.1"`](https://github.com/IdentityPython/djangosaml2/blob/v1.11.1-1/setup.py#L30).

6. The `buildPhase` for `seahub` fails to import `seaserv` because [it requires some environment variables to be set](https://github.com/haiwen/seafile-server/blob/f0e82f8fb79b6edf8abb49d4cfd46f8029cbdffe/python/seaserv/service.py#L32-L41).

Expand this for an `npb` report with a concrete patch that fixes the build; some of this probably shouldn't actually be merged as part of this PR, this is just to show all the necessary pieces for the build to succeed.
## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 68d5926e4bf39c40166aaf51212d87fb1ccda3f3 → 73129f1f4f5962bde14175c346bc800c6b365c80\*

Expand this for a reproducible command.
```sh
npb --base 68d5926e4bf39c40166aaf51212d87fb1ccda3f3 --head 73129f1f4f5962bde14175c346bc800c6b365c80 --patch /dev/stdin --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/by-name/se/seafile-server/libevhtp.nix b/pkgs/by-name/se/seafile-server/libevhtp.nix
index 4bf172be53a9..e74b241f757b 100644
--- a/pkgs/by-name/se/seafile-server/libevhtp.nix
+++ b/pkgs/by-name/se/seafile-server/libevhtp.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LcZu46NxY7rJNMNqo3/x7SMGExL7OTjvXxI5KjyTwOU=";
   };
 
+  # This fork vendors a 2014-era copy of oniguruma whose hash table API uses
+  # unprototyped function pointers (`int (*compare)()`, `int (*)(ANYARGS)` with
+  # ANYARGS expanding to nothing). GCC 15 defaults to -std=gnu23, where `()`
+  # means "no parameters", so every call through those pointers is an error.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ libevent ];
diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
index 62c052b351c8..d685274a4b5f 100644
--- a/pkgs/by-name/se/seafile-server/package.nix
+++ b/pkgs/by-name/se/seafile-server/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     # seaf_delete_repo_tokens declared in seaf-utils.h but not included in fsck.c.
     (fetchpatch {
       url = "https://github.com/haiwen/seafile-server/commit/a04c027917c0f5efbb12bec563ec5469c7d3eb86.patch";
-      hash = "sha256-+d0g8xkeB99qV+Kfuk64nefHzCJzL8xrf05k2Eg73xA=";
+      hash = "sha256-ziIrtiwRq87J7EP/Qn8l+RMZ5JVzTHObJuc82oyxDYc=";
     })
   ];
 
diff --git a/pkgs/by-name/se/seahub/package.nix b/pkgs/by-name/se/seahub/package.nix
index f65a35f940b7..d85c68ff6ddb 100644
--- a/pkgs/by-name/se/seahub/package.nix
+++ b/pkgs/by-name/se/seahub/package.nix
@@ -26,7 +26,7 @@ let
       hash = "sha256-vGIcJuY/RHmfsEngr1XRkA2Lls9hUl/6XTbUJVz5Ndk=";
     };
   });
-  xmlschemaCompat = py.xmlschema.overridePythonAttrs (_: rec {
+  xmlschemaCompat = py.xmlschema.overridePythonAttrs (old: rec {
     version = "2.5.1";
     src = fetchFromGitHub {
       owner = "sissaschool";
@@ -35,6 +35,17 @@ let
       hash = "sha256-qUc67KdCcnPZszgUiET9T8vpmI1QoM95vzLPAU+4lnI=";
     };
     dependencies = [ elementpathCompat ];
+
+    # These tests count the warnings raised inside a
+    # warnings.catch_warnings(record=True) block. 2.5.1 predates Python 3.14's
+    # deprecation of pathlib.PurePath.as_uri(), which it still calls, so two
+    # extra DeprecationWarnings land in the same buffer and the counts come out
+    # 1 -> 3 and 3 -> 9. The suite is fully green on 3.13, so this is warning
+    # noise rather than a real failure.
+    disabledTests = old.disabledTests or [ ] ++ [
+      "test_schema_resource_access"
+      "test_wrong_includes_and_imports"
+    ];
   });
   pysaml2Compat = py.pysaml2.override { xmlschema = xmlschemaCompat; };
   djangosaml2Compat = py.djangosaml2.override { pysaml2 = pysaml2Compat; };
@@ -98,7 +109,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     python-cas
     djangosaml2Compat
     pysaml2Compat
-    future # Not imported but seen in pins
 
     (python3.pkgs.toPythonModule (seafile-server.override { inherit python3; }))
   ];
@@ -122,6 +132,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # Thirdpart is vendored in-tree, so grab it into env
     export PYTHONPATH="$PWD/thirdpart:$PYTHONPATH"
 
+    # seahub/settings.py does `from seaserv import FILE_SERVER_PORT` at module
+    # scope, and seaserv raises ImportError unless SEAFILE_DATA_DIR (or
+    # SEAFILE_CONF_DIR) and SEAFILE_CENTRAL_CONF_DIR are set. None of the
+    # management commands below contact a server, so empty scratch dirs are
+    # enough to get past the import.
+    export SEAFILE_DATA_DIR="$NIX_BUILD_TOP/seafile-data"
+    export SEAFILE_CENTRAL_CONF_DIR="$NIX_BUILD_TOP/seafile-conf"
+    mkdir -p "$SEAFILE_DATA_DIR" "$SEAFILE_CENTRAL_CONF_DIR"
+
     # No live seafile/ccnet server or database is needed for any of these:
     # they only touch translation catalogs and static assets.
     python3 manage.py compilemessages
diff --git a/pkgs/development/python-modules/djangosaml2/default.nix b/pkgs/development/python-modules/djangosaml2/default.nix
index ea3176a477ac..f4874400abac 100644
--- a/pkgs/development/python-modules/djangosaml2/default.nix
+++ b/pkgs/development/python-modules/djangosaml2/default.nix
@@ -10,13 +10,16 @@
 
 buildPythonPackage rec {
   pname = "djangosaml2";
-  version = "1.11.1-1";
+  version = "1.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "IdentityPython";
     repo = "djangosaml2";
-    tag = "v${version}";
+    # Upstream re-released 1.11.1 as v1.11.1-1 (one packaging commit on top)
+    # without bumping setup.py, which still says version="1.11.1"; using the
+    # tag as the derivation version makes pythonMetadataCheckPhase fail.
+    tag = "v${version}-1";
     hash = "sha256-f7VgysfGpwt4opmXXaigRsOBS506XB/jZV1zRiYwZig=";
   };
 
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 4 packages
- `python313Packages.python-cas`
- `python314Packages.python-cas`
- `seafile-server`
- `seahub`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 4 packages
- `python313Packages.python-cas`
- `python314Packages.python-cas`
- `seafile-server`
- `seahub`

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `python313Packages.python-cas`
- `python314Packages.python-cas`
