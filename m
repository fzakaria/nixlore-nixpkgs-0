From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbset: fix cross build
Date: Wed, 10 Jun 2026 11:50:17 +0000
Message-ID: <530321.patch.c62b71a01e33@nixpkgs.nixlore.dev>
In-Reply-To: <530321@nixpkgs.nixlore.dev>
References: <530321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530321/commits/c62b71a01e3380476cca01cf5d65facea73a0c00
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise `nix build .#pkgsCross.riscv64.fbset` fails with

> bash: line 1: gcc: command not found
---
 pkgs/by-name/fb/fbset/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fb/fbset/package.nix b/pkgs/by-name/fb/fbset/package.nix
index 34b43971a194..b774a3906eca 100644
--- a/pkgs/by-name/fb/fbset/package.nix
+++ b/pkgs/by-name/fb/fbset/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
     flex
   ];
 
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
   installFlags = [ "DESTDIR=$(out)" ];
 
   passthru = {
