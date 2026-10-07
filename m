From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.croniter: relax packaging
Date: Wed, 07 Oct 2026 18:13:14 +0000
Message-ID: <571450.patch.232d225d4c9c@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/232d225d4c9c47eac2735f3799c4edacece3efb9
X-GitHub-Login: attilaolah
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
