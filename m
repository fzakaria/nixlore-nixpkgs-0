From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-typeracer: 2.1.3 -> 2.1.5
Date: Tue, 25 Nov 2025 02:37:30 +0000
Message-ID: <464780.patch.95cab9cc9f14@nixpkgs.nixlore.dev>
In-Reply-To: <464780@nixpkgs.nixlore.dev>
References: <464780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464780/commits/95cab9cc9f141698db62ce7139a21e9d517aac9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4df2ede0b337c8c523d218eb3ab5a4267f9edd39)
---
 .../by-name/te/terminal-typeracer/package.nix | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/te/terminal-typeracer/package.nix b/pkgs/by-name/te/terminal-typeracer/package.nix
index 01f3fae63a12..69b75f9ad48f 100644
--- a/pkgs/by-name/te/terminal-typeracer/package.nix
+++ b/pkgs/by-name/te/terminal-typeracer/package.nix
@@ -4,29 +4,27 @@
   fetchFromGitLab,
   rustPlatform,
   pkg-config,
-  libgit2,
   openssl,
   sqlite,
   libiconv,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "terminal-typeracer";
-  version = "2.1.3";
+  version = "2.1.5";
 
   src = fetchFromGitLab {
     owner = "ttyperacer";
     repo = "terminal-typeracer";
-    rev = "v${version}";
-    hash = "sha256-S3OW6KihRd6ReTWUXRb1OWC7+YoxehjFRBxcnJVgImU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7LKpOO+PVGGtFJh1dZW/n/zovTxxZbb2VQwzgmjZhIY=";
   };
 
-  cargoHash = "sha256-WYqbG0iSVvnRLCy5Qs4wr72LjQ6uPgskVWP62Af0RQ8=";
+  cargoHash = "sha256-PECQ6KoHLPgUosC7gxniIoLHA5tWb0JfAUm93XFCcpk=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    libgit2
     openssl
     sqlite
   ]
@@ -34,15 +32,17 @@ rustPlatform.buildRustPackage rec {
     libiconv
   ];
 
-  OPENSSL_NO_VENDOR = 1;
-  LIBGIT2_NO_VENDOR = 1;
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+    LIBGIT2_NO_VENDOR = 0;
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Open source terminal based version of Typeracer written in rust";
     homepage = "https://gitlab.com/ttyperacer/terminal-typeracer";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ yoctocell ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yoctocell ];
     mainProgram = "typeracer";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
