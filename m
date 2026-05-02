From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] picard: use writableTmpDirAsHomeHook
Date: Sat, 02 May 2026 18:36:13 +0000
Message-ID: <515936.patch.09504c40570b@nixpkgs.nixlore.dev>
In-Reply-To: <515936@nixpkgs.nixlore.dev>
References: <515936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515936/commits/09504c40570b5ea145d0e854da7a0f5882fdd7e5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 78f406dc7cf4..ac20983660dd 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -9,6 +9,8 @@
 
   enablePlayback ? true,
   gst_all_1,
+
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -68,10 +70,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [
     pythonPackages.pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
   doCheck = true;
 
   # In order to spare double wrapping, we use:
