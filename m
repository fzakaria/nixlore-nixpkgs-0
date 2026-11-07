From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terminal-typeracer: add updateScript
Date: Sat, 07 Nov 2026 12:50:09 +0000
Message-ID: <584467.patch.791bfac71ab2@nixpkgs.nixlore.dev>
In-Reply-To: <584467@nixpkgs.nixlore.dev>
References: <584467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584467/commits/791bfac71ab21f3d3427446da8bb8de2e1d5e248
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-typeracer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/terminal-typeracer/package.nix b/pkgs/by-name/te/terminal-typeracer/package.nix
index 69b75f9ad48f..cb2ffe9ad4f8 100644
--- a/pkgs/by-name/te/terminal-typeracer/package.nix
+++ b/pkgs/by-name/te/terminal-typeracer/package.nix
@@ -7,6 +7,7 @@
   openssl,
   sqlite,
   libiconv,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     LIBGIT2_NO_VENDOR = 0;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open source terminal based version of Typeracer written in rust";
     homepage = "https://gitlab.com/ttyperacer/terminal-typeracer";
