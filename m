From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: add pipewire to passthru.tests
Date: Sat, 14 Nov 2026 12:03:50 +0000
Message-ID: <588104.patch.6cb11abaed7f@nixpkgs.nixlore.dev>
In-Reply-To: <588104@nixpkgs.nixlore.dev>
References: <588104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588104/commits/6cb11abaed7f4355afa4e23a312a352cd1ad1fc0
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcamera/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index ccc88e65e3c5..1e69ddebef3d 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -32,6 +32,9 @@
   libjpeg,
   libtiff,
   SDL2,
+
+  # for passthru.tests
+  pipewire,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -166,7 +169,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
 
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      inherit pipewire;
+    };
   };
 
   meta = {
