From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nftables: fix static build"
Date: Fri, 10 Oct 2025 02:07:50 +0000
Message-ID: <450525.patch.091e1a9b5271@nixpkgs.nixlore.dev>
In-Reply-To: <450525@nixpkgs.nixlore.dev>
References: <450525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450525/commits/091e1a9b5271be6208b0a827593b69154d5a3ec2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 694ac98bd67e148f55e2ad9b2fba4213b00c7ad3.

Fixes #450521
---
 pkgs/os-specific/linux/nftables/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index c60be5f264bd..070a26000260 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -23,7 +23,6 @@
   iptables,
   nixosTests,
   gitUpdater,
-  ncurses,
 }:
 
 stdenv.mkDerivation rec {
@@ -53,8 +52,7 @@ stdenv.mkDerivation rec {
     docbook_xsl
     findXMLCatalogs
     libxslt
-  ]
-  ++ lib.optional stdenv.hostPlatform.isStatic ncurses;
+  ];
 
   buildInputs = [
     libmnl
@@ -66,8 +64,6 @@ stdenv.mkDerivation rec {
   ++ lib.optional withCli libedit
   ++ lib.optional withXtables iptables;
 
-  env.NIX_LDFLAGS = if stdenv.hostPlatform.isStatic then "-lncursesw" else null;
-
   configureFlags = [
     "--with-json"
     (lib.withFeatureAs withCli "cli" "editline")
