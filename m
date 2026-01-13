From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nile: modernize
Date: Tue, 13 Jan 2026 13:29:40 +0000
Message-ID: <479685.patch.72d327352c58@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/72d327352c58d2acd8106514e674a158c046017d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nile/package.nix | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ni/nile/package.nix b/pkgs/by-name/ni/nile/package.nix
index fb7a9f744c17..7b4d5854b25c 100644
--- a/pkgs/by-name/ni/nile/package.nix
+++ b/pkgs/by-name/ni/nile/package.nix
@@ -5,24 +5,21 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "1.1.2";
-in
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nile";
-  inherit version;
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "imLinguin";
     repo = "nile";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/C4b8wPKWHGgiheuAN7AvU+KcD5aj5i6KzgFSdTIkNI=";
   };
 
-  disabled = python3Packages.pythonOlder "3.8";
+  build-system = with python3Packages; [ setuptools ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     setuptools
     requests
     protobuf
@@ -43,14 +40,16 @@ python3Packages.buildPythonApplication {
 
   pythonImportsCheck = [ "nile" ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = {
     description = "Unofficial Amazon Games client";
-    mainProgram = "nile";
     homepage = "https://github.com/imLinguin/nile";
-    license = with lib.licenses; [ gpl3 ];
-  };
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
+    changelog = "https://github.com/imLinguin/nile/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "nile";
+    maintainers = [ ];
   };
-}
+})
