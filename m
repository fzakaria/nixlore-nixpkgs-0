From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terminal-typeracer: 2.1.5 -> 2.2.0
Date: Sat, 07 Nov 2026 12:50:10 +0000
Message-ID: <584467.patch.7e01f9729f20@nixpkgs.nixlore.dev>
In-Reply-To: <584467@nixpkgs.nixlore.dev>
References: <584467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584467/commits/7e01f9729f206373694bc0eeb690bb4f44ffae8d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/ttyperacer/terminal-typeracer/-/releases/v2.1.6
https://gitlab.com/ttyperacer/terminal-typeracer/-/releases/v2.2.0
---
 pkgs/by-name/te/terminal-typeracer/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/terminal-typeracer/package.nix b/pkgs/by-name/te/terminal-typeracer/package.nix
index cb2ffe9ad4f8..63e60933588e 100644
--- a/pkgs/by-name/te/terminal-typeracer/package.nix
+++ b/pkgs/by-name/te/terminal-typeracer/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   rustPlatform,
   pkg-config,
+  libgit2,
   openssl,
   sqlite,
   libiconv,
@@ -12,20 +13,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "terminal-typeracer";
-  version = "2.1.5";
+  version = "2.2.0";
 
   src = fetchFromGitLab {
     owner = "ttyperacer";
     repo = "terminal-typeracer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7LKpOO+PVGGtFJh1dZW/n/zovTxxZbb2VQwzgmjZhIY=";
+    hash = "sha256-xBuHYxpMh/gfdbzCK6lWr6n2rY6WcF3v1/Kx6AtzvKk=";
   };
 
-  cargoHash = "sha256-PECQ6KoHLPgUosC7gxniIoLHA5tWb0JfAUm93XFCcpk=";
+  cargoHash = "sha256-/g7xRWN+yiN9k3+nfxvQ3Ku4Yr7orHwa5jcXY3S+HSg=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    libgit2
     openssl
     sqlite
   ]
@@ -33,11 +35,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libiconv
   ];
 
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-    LIBGIT2_NO_VENDOR = 0;
-  };
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
