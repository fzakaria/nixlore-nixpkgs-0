From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] music-assistant: fix On-device ML inference capability check
Date: Fri, 31 Jul 2026 10:02:38 +0000
Message-ID: <547702.patch.1013756b0c3c@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/1013756b0c3c559b0f0369db8921c7b162685efb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../music-assistant/inherit-env-for-avx2-check.diff  | 12 ++++++++++++
 pkgs/by-name/mu/music-assistant/package.nix          | 11 ++++++++---
 2 files changed, 20 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff

diff --git a/pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff b/pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff
new file mode 100644
index 000000000000..87f2f3d0a06e
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/inherit-env-for-avx2-check.diff
@@ -0,0 +1,12 @@
+diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
+index cff01821a..5e0aa0957 100644
+--- a/music_assistant/helpers/util.py
++++ b/music_assistant/helpers/util.py
+@@ -480,6 +480,7 @@ async def _run_ml_inference_probe() -> int | None:
+             _ml_inference_probe.__name__,
+             stdout=asyncio.subprocess.DEVNULL,
+             stderr=asyncio.subprocess.DEVNULL,
++            env=os.environ.copy(),
+         )
+     except OSError as err:
+         LOGGER.warning("Could not start the ML inference capability probe: %s", err)
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 64d8aa9557b6..55eb3ab9e47a 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -71,8 +71,6 @@ let
   providerDependencies = lib.concatMap (
     provider: (providerPackages.${provider} pythonPackages)
   ) providers;
-
-  pythonPath = pythonPackages.makePythonPath providerDependencies;
 in
 
 assert
@@ -125,6 +123,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # As providers must be configured through the nixos module, there is no gain
     # if Music Assistant tries to enable some of them without the proper dependencies.
     ./disable-default-provider.diff
+
+    # Fixes this warning on startup:
+    #  On-device ML inference capability probe was inconclusive (exit code 1); assuming this CPU is capable
+    # Music-Assistant's site-packages is injected via passthru.pythonPath, because $out cannot be used with replaceVars
+    ./inherit-env-for-avx2-check.diff
   ];
 
   postPatch = ''
@@ -320,11 +323,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   passthru = {
     inherit
       pythonPackages
-      pythonPath
       providerPackages
       providerNames
       ;
     providersBuiltins = providersMeta.builtins;
+    pythonPath =
+      pythonPackages.makePythonPath providerDependencies
+      + ":${finalAttrs.finalPackage}/${pythonPackages.python.sitePackages}";
     tests = nixosTests.music-assistant;
   };
 
