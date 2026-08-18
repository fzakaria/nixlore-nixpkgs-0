From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.croniter: relax packaging
Date: Tue, 18 Aug 2026 19:12:29 +0000
Message-ID: <554025.patch.06f2b3ed82e9@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/06f2b3ed82e9eaf3e804aab3570e8ccff23dcd74
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/croniter/default.nix           | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
index f6c96015ca32..cf8b3ff002b0 100644
--- a/pkgs/development/python-modules/croniter/default.nix
+++ b/pkgs/development/python-modules/croniter/default.nix
@@ -26,6 +26,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Ff6fHFBOBQmrf8OLPNuhHjRqyPuS1sStd5hWh4oI0cI=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.30.1" "hatchling>=1.30.1" \
+      --replace-fail "packaging==26.2" "packaging"
+  '';
+
   build-system = [
     hatchling
     packaging
@@ -40,18 +46,13 @@ buildPythonPackage (finalAttrs: {
     tzlocal
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.30.1" "hatchling>=1.30.1"
-  '';
-
-  pythonImportsCheck = [ "croniter" ];
-
   nativeInstallCheckInputs = [
     versionCheckHook
     which
   ];
 
+  pythonImportsCheck = [ "croniter" ];
+
   versionCheckProgramArg = "${placeholder "out"}/${python.sitePackages}";
 
   preInstallCheck = ''
