From: "unhighghlow" <132668972+unhighghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pidginPackages.tdlib-purple: apply suggestions from code review
Date: Mon, 29 Jun 2026 17:17:41 +0000
Message-ID: <536731.patch.238f6d2fcd88@nixpkgs.nixlore.dev>
In-Reply-To: <536731@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731/commits/238f6d2fcd88a7672b2cb6fbff843543616946a3
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: chocoblocko9 <91826251+chocoblocko9@users.noreply.github.com>
---
 .../pidgin/pidgin-plugins/tdlib-purple/default.nix  | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
index 3a231cb3861b..2c82d1852148 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
@@ -9,15 +9,17 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tdlib-purple";
   version = "1.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "adrighem";
     repo = "tdlib-purple";
-    rev = "tdlib-purple-v${version}";
-    sha256 = "sha256-H7fb/kYSjplrazwMbqQD9uLVUadIsn+O810G4Qhx6Rk=";
+    tag = "tdlib-purple-v${finalAttrs.version}";
+    hash = "sha256-H7fb/kYSjplrazwMbqQD9uLVUadIsn+O810G4Qhx6Rk=";
   };
 
   preConfigure = ''
@@ -25,6 +27,8 @@ stdenv.mkDerivation rec {
     sed -i -e 's|DESTINATION.*PURPLE_DATA_DIR}|DESTINATION "share|' CMakeLists.txt
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libwebp
@@ -42,8 +46,9 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/adrighem/tdlib-purple";
     description = "libpurple Telegram plugin using tdlib";
+    changelog = "https://github.com/adrighem/tdlib-purple/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ highghlow ];
     platforms = lib.platforms.unix;
   };
-}
+})
