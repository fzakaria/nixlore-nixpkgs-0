From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libhv: modernize
Date: Sat, 25 Oct 2025 13:46:11 +0000
Message-ID: <455550.patch.07dbd17ee4cf@nixpkgs.nixlore.dev>
In-Reply-To: <455550@nixpkgs.nixlore.dev>
References: <455550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455550/commits/07dbd17ee4cfab0f671c0aac791aada0436e495d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhv/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libhv/package.nix b/pkgs/by-name/li/libhv/package.nix
index f764e0f0000b..54e168cb80ee 100644
--- a/pkgs/by-name/li/libhv/package.nix
+++ b/pkgs/by-name/li/libhv/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ithewei";
     repo = "libhv";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-YIWXdAZsWeSdtPtBaf/t9t68dFKw2nY0bvgMrzCEE5U=";
   };
 
@@ -26,19 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DENABLE_UDS=ON"
-    "-DWITH_MQTT=ON"
-    "-DWITH_CURL=ON"
-    "-DWITH_NGHTTP2=ON"
-    "-DWITH_OPENSSL=ON"
-    "-DWITH_KCP=ON"
+    (lib.cmakeBool "ENABLE_UDS" true)
+    (lib.cmakeBool "WITH_MQTT" true)
+    (lib.cmakeBool "WITH_CURL" true)
+    (lib.cmakeBool "WITH_NGHTTP2" true)
+    (lib.cmakeBool "WITH_OPENSSL" true)
+    (lib.cmakeBool "WITH_KCP" true)
   ];
 
-  meta = with lib; {
+  meta = {
     description = "C/c++ network library for developing TCP/UDP/SSL/HTTP/WebSocket/MQTT client/server";
     homepage = "https://github.com/ithewei/libhv";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
   };
 })
