From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] cmst: modernise
Date: Tue, 09 Dec 2025 03:32:47 +0000
Message-ID: <469165.patch.502a93fdce0a@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/502a93fdce0aff242a0f38a31268c78395c8bfbc
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmst/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cm/cmst/package.nix b/pkgs/by-name/cm/cmst/package.nix
index a6cfdf31b42a..dbf87ce4163d 100644
--- a/pkgs/by-name/cm/cmst/package.nix
+++ b/pkgs/by-name/cm/cmst/package.nix
@@ -6,15 +6,15 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cmst";
   version = "2023.03.14";
 
   src = fetchFromGitHub {
     repo = "cmst";
     owner = "andrew-bibb";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-yTqPxywPbtxTy1PPG+Mq64u8MrB27fEdmt1B0pn0BVk=";
+    tag = "${finalAttrs.pname}-${finalAttrs.version}";
+    hash = "sha256-yTqPxywPbtxTy1PPG+Mq64u8MrB27fEdmt1B0pn0BVk=";
   };
 
   nativeBuildInputs = [
@@ -32,18 +32,18 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.updateScript = gitUpdater {
-    rev-prefix = "${pname}-";
+    rev-prefix = "${finalAttrs.pname}-";
   };
 
-  meta = with lib; {
+  meta = {
     description = "QT GUI for Connman with system tray icon";
     mainProgram = "cmst";
     homepage = "https://github.com/andrew-bibb/cmst";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       matejc
       romildo
     ];
-    platforms = platforms.linux;
-    license = licenses.mit;
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
   };
-}
+})
