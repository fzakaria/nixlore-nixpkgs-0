From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.opensfm: add update script
Date: Thu, 12 Feb 2026 00:36:52 +0000
Message-ID: <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
In-Reply-To: <489592@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592/commits/2ea79917df8758773a31bd35734ecea88a6c0ac6
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 450acba3784a..a9c83c94f107 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
   cmake,
   opencv-python,
   ceres-solver,
@@ -129,6 +130,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "opensfm" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     maintainers = [
