From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.10.5 -> 2.10.6
Date: Fri, 09 Oct 2026 23:17:32 +0000
Message-ID: <572285.patch.056ed1f14042@nixpkgs.nixlore.dev>
In-Reply-To: <572285@nixpkgs.nixlore.dev>
References: <572285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572285/commits/056ed1f14042c87500cab727082839c704731e4e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.10.5...2.10.6
Changelog: https://github.com/music-assistant/server/releases/tag/2.10.6
---
 .../music-assistant/inherit-env-for-avx2-check.diff  | 12 ------------
 pkgs/by-name/mu/music-assistant/package.nix          |  9 ++-------
 pkgs/by-name/mu/music-assistant/providers.nix        |  2 +-
 3 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff

diff --git a/pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff b/pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff
deleted file mode 100644
index 87f2f3d0a06e..000000000000
--- a/pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
-index cff01821a..5e0aa0957 100644
---- a/music_assistant/helpers/util.py
-+++ b/music_assistant/helpers/util.py
-@@ -480,6 +480,7 @@ async def _run_ml_inference_probe() -> int | None:
-             _ml_inference_probe.__name__,
-             stdout=asyncio.subprocess.DEVNULL,
-             stderr=asyncio.subprocess.DEVNULL,
-+            env=os.environ.copy(),
-         )
-     except OSError as err:
-         LOGGER.warning("Could not start the ML inference capability probe: %s", err)
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 3b4f35f40b89..3536600c9199 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -78,7 +78,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.5";
+  version = "2.10.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-zTXe3v3TqQ1NyzuUm1g3xTUGK/BJPRUjIxrIWolfET0=";
+    hash = "sha256-LnHxdaTVz0GHouPGDjQFEp7JOWOoiT4+B1NFWSL9Pys=";
   };
 
   patches = [
@@ -123,11 +123,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # As providers must be configured through the nixos module, there is no gain
     # if Music Assistant tries to enable some of them without the proper dependencies.
     ./disable-default-provider.diff
-
-    # Fixes this warning on startup:
-    #  On-device ML inference capability probe was inconclusive (exit code 1); assuming this CPU is capable
-    # Music-Assistant's site-packages is injected via passthru.pythonPath, because $out cannot be used with replaceVars
-    ./inherit-env-for-avx2-check.diff
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 476bd19c09db..327ac5c6fd8d 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.5";
+  version = "2.10.6";
   builtins = [
     "builtin"
     "coverartarchive"
