From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpdump: 1.10 -> 2.00
Date: Mon, 07 Sep 2026 23:03:49 +0000
Message-ID: <561074.patch.1d49abb5274f@nixpkgs.nixlore.dev>
In-Reply-To: <561074@nixpkgs.nixlore.dev>
References: <561074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561074/commits/1d49abb5274fa3589109a0432063dd2c3a1d30fd
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dhcpdump-org/dhcpdump/compare/v1.10...v2.00

Changelog: https://github.com/dhcpdump-org/dhcpdump/releases/tag/v2.00
---
 pkgs/by-name/dh/dhcpdump/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dh/dhcpdump/package.nix b/pkgs/by-name/dh/dhcpdump/package.nix
index a7f5b6a13c79..55a9ca58d2ba 100644
--- a/pkgs/by-name/dh/dhcpdump/package.nix
+++ b/pkgs/by-name/dh/dhcpdump/package.nix
@@ -3,30 +3,34 @@
   stdenv,
   fetchFromGitHub,
   perl,
+  pkg-config,
   installShellFiles,
   libpcap,
+  yascreen,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dhcpdump";
-  version = "1.10";
+  version = "2.00";
 
   src = fetchFromGitHub {
     owner = "dhcpdump-org";
     repo = "dhcpdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EtCwtRvAvZdfW/6MjHEXJTHoD/OknJeZJ7q0qb+CzeE=";
+    hash = "sha256-yIrB8ALkaewRpZduKCnnrpnr+H7mHSv9wrFAQaeQ8HU=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
     perl # pod2man
+    pkg-config
     installShellFiles
   ];
 
   buildInputs = [
     libpcap
+    yascreen
   ];
 
   installPhase = ''
