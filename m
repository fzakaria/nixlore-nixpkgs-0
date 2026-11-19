From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] snappy: 1.2.2 -> 1.3.1 and add update script
Date: Thu, 19 Nov 2026 16:32:03 +0000
Message-ID: <590515.patch.1893368ac807@nixpkgs.nixlore.dev>
In-Reply-To: <590515@nixpkgs.nixlore.dev>
References: <590515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590515/commits/1893368ac807704c8f65e10b97225e66a1703a40
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snappy/package.nix b/pkgs/by-name/sn/snappy/package.nix
index 7cad9fc27a63..99b769869fab 100644
--- a/pkgs/by-name/sn/snappy/package.nix
+++ b/pkgs/by-name/sn/snappy/package.nix
@@ -5,17 +5,18 @@
   cmake,
   fetchpatch,
   static ? stdenv.hostPlatform.isStatic,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snappy";
-  version = "1.2.2";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "snappy";
     rev = finalAttrs.version;
-    hash = "sha256-bMZD8EI9dvDGupfos4hi/0ShBkrJlI5Np9FxE6FfrNE=";
+    hash = "sha256-QVBzdVdQAHOBD7wwbOncYNbA4unRgTLI2Xac9RjERM4=";
   };
 
   patches = [
@@ -65,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   #checkTarget = "test";
 
   # requires gbenchmark and gtest but it also installs them out $dev
