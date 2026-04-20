From: "Karui \"second2050\" Hoshimiya" <git@second2050.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] contour: 0.6.2.8008 -> 0.6.3.8249
Date: Mon, 20 Apr 2026 09:38:06 +0000
Message-ID: <511697.patch.ea7d5b27b756@nixpkgs.nixlore.dev>
In-Reply-To: <511697@nixpkgs.nixlore.dev>
References: <511697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511697/commits/ea7d5b27b75685daaf2b8b74d5b52b70c99df431
X-GitHub-Login: second2050
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contour/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index d89b1883f771..2bd48c0e14b6 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "contour";
-  version = "0.6.2.8008";
+  version = "0.6.3.8249";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "contour";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xbJxV1q7+ddhnH0jDYzqVHwARCD0EyVh3POFRkl4d1Q=";
+    hash = "sha256-+rr1bn4O5v9rXyoIx+ejL+qe5Kf2bFpgWA3DkWRcDYk=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./remove-deep-flag-from-codesign.diff
   ];
 
+  # Dependencies are already managed by nix
+  cmakeFlags = [ "-DCONTOUR_USE_CPM=OFF" ];
+
   outputs = [
     "out"
     "terminfo"
