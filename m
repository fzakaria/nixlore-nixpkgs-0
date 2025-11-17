From: "theeasternfurry" <theeasternfurry@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termusic: build with libopus
Date: Mon, 17 Nov 2025 02:29:59 +0000
Message-ID: <462446.patch.570c3b358298@nixpkgs.nixlore.dev>
In-Reply-To: <462446@nixpkgs.nixlore.dev>
References: <462446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462446/commits/570c3b3582989d8fc54d9241bc7a905e68e69fb6
X-GitHub-Login: theeasternfurry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termusic/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termusic/package.nix b/pkgs/by-name/te/termusic/package.nix
index b195411625a3..be9e2a2057af 100644
--- a/pkgs/by-name/te/termusic/package.nix
+++ b/pkgs/by-name/te/termusic/package.nix
@@ -1,5 +1,6 @@
 {
   alsa-lib,
+  cmake,
   dbus,
   fetchFromGitHub,
   glib,
@@ -11,6 +12,7 @@
   protobuf,
   rustPlatform,
   sqlite,
+  libopus,
   stdenv,
 }:
 
@@ -29,10 +31,13 @@ rustPlatform.buildRustPackage rec {
 
   useNextest = true;
 
+  buildFeatures = [ "rusty-libopus" ];
+
   nativeBuildInputs = [
     pkg-config
     protobuf
     rustPlatform.bindgenHook
+    cmake
   ];
 
   buildInputs = [
@@ -42,6 +47,7 @@ rustPlatform.buildRustPackage rec {
     mpv-unwrapped
     openssl
     sqlite
+    libopus
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
@@ -51,7 +57,10 @@ rustPlatform.buildRustPackage rec {
     description = "Terminal Music Player TUI written in Rust";
     homepage = "https://github.com/tramhao/termusic";
     license = with lib.licenses; [ gpl3Only ];
-    maintainers = with lib.maintainers; [ devhell ];
+    maintainers = with lib.maintainers; [
+      devhell
+      theeasternfurry
+    ];
     mainProgram = "termusic";
   };
 }
