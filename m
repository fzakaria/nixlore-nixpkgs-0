From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-shell: don't link with ld.gold
Date: Fri, 11 Dec 2026 03:39:07 +0000
Message-ID: <600608.patch.f6873806398c@nixpkgs.nixlore.dev>
In-Reply-To: <600608@nixpkgs.nixlore.dev>
References: <600608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600608/commits/f6873806398c0b0458dcbfa1744a96ffa16a302c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USE_LD_GOLD defaults to ON; GNU gold is deprecated so disable its use.
---
 pkgs/development/tools/mysql-shell/8.nix | 1 +
 pkgs/development/tools/mysql-shell/9.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/tools/mysql-shell/8.nix b/pkgs/development/tools/mysql-shell/8.nix
index 7c6b7680e282..46a49279ebd7 100644
--- a/pkgs/development/tools/mysql-shell/8.nix
+++ b/pkgs/development/tools/mysql-shell/8.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-DWITH_ZLIB=system"
       "-DWITH_PROTOBUF=system"
       "-DHAVE_PYTHON=1"
+      "-DUSE_LD_GOLD=OFF"
     )
   '';
 
diff --git a/pkgs/development/tools/mysql-shell/9.nix b/pkgs/development/tools/mysql-shell/9.nix
index 5f68b885640e..9b317f881307 100644
--- a/pkgs/development/tools/mysql-shell/9.nix
+++ b/pkgs/development/tools/mysql-shell/9.nix
@@ -150,6 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-DWITH_ZLIB=system"
       "-DWITH_PROTOBUF=system"
       "-DHAVE_PYTHON=1"
+      "-DUSE_LD_GOLD=OFF"
     )
   '';
 
