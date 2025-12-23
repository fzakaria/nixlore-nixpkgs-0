From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmhash: fix build regression with clang
Date: Tue, 23 Dec 2025 07:28:58 +0000
Message-ID: <473512.patch.8adf593e908f@nixpkgs.nixlore.dev>
In-Reply-To: <473512@nixpkgs.nixlore.dev>
References: <473512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473512/commits/8adf593e908ff04e21d933291886217d91df15e8
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmhash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmhash/package.nix b/pkgs/by-name/li/libmhash/package.nix
index 1c3ed89fba10..89cbb8c679d3 100644
--- a/pkgs/by-name/li/libmhash/package.nix
+++ b/pkgs/by-name/li/libmhash/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   patches = [ ./autotools-define-conflict-debian-fix.patch ];
 
   # Fix build with gcc15
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
 
   meta = {
     description = "Hash algorithms library";
