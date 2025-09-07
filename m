From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nftables: fix static build
Date: Sun, 07 Sep 2025 22:54:20 +0000
Message-ID: <441065.patch.694ac98bd67e@nixpkgs.nixlore.dev>
In-Reply-To: <441065@nixpkgs.nixlore.dev>
References: <441065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441065/commits/694ac98bd67e148f55e2ad9b2fba4213b00c7ad3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index f260c8edc33b..92bb56821046 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -23,6 +23,7 @@
   iptables,
   nixosTests,
   gitUpdater,
+  ncurses,
 }:
 
 stdenv.mkDerivation rec {
@@ -52,7 +53,8 @@ stdenv.mkDerivation rec {
     docbook_xsl
     findXMLCatalogs
     libxslt
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isStatic ncurses;
 
   buildInputs = [
     libmnl
@@ -64,6 +66,8 @@ stdenv.mkDerivation rec {
   ++ lib.optional withCli libedit
   ++ lib.optional withXtables iptables;
 
+  env.NIX_LDFLAGS = if stdenv.hostPlatform.isStatic then "-lncursesw" else null;
+
   configureFlags = [
     "--with-json"
     (lib.withFeatureAs withCli "cli" "editline")
