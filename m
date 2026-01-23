From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.setuptools-rust: revert "adjust setupHook inclusion condition"
Date: Fri, 23 Jan 2026 00:26:31 +0000
Message-ID: <482866.patch.fbe782543081@nixpkgs.nixlore.dev>
In-Reply-To: <482866@nixpkgs.nixlore.dev>
References: <482866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482866/commits/fbe7825430813229220b35ee475a69d3e7e57dd9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools-rust/default.nix           | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index 79158cf1ea63..a13c0e7be526 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -43,16 +43,11 @@ buildPythonPackage rec {
   # integrate the setup hook to set up the build environment for cross compilation
   # this hook is automatically propagated to consumers using setuptools-rust as build-system
   #
-  # No need for the setup hook when python.pythonOnTargetForTarget is empty,
-  # or when the host & target platforms are the same.
-  #
+  # Only include the setup hook if python.pythonOnTargetForTarget is not empty.
   # python.pythonOnTargetForTarget is not always available, for example in
   # pkgsLLVM.python3.pythonOnTargetForTarget. cross build with pkgsLLVM should not be affected.
   setupHook =
-    if
-      python.pythonOnTargetForTarget == { }
-      || (lib.systems.equals stdenv.hostPlatform stdenv.targetPlatform)
-    then
+    if python.pythonOnTargetForTarget == { } then
       null
     else
       replaceVars ./setuptools-rust-hook.sh {
