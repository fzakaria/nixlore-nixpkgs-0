From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netbsd.make: set meta.platforms to netbsd
Date: Sun, 15 Nov 2026 13:21:21 +0000
Message-ID: <588598.patch.dcae4331101e@nixpkgs.nixlore.dev>
In-Reply-To: <588598@nixpkgs.nixlore.dev>
References: <588598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588598/commits/dcae4331101eeb4609e16dd92cd659481725f873
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package never worked on x86_64-linux
see https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.make.x86_64-linux/all
---
 pkgs/os-specific/bsd/netbsd/pkgs/make.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make.nix
index 266afa36ad72..ab2da7376183 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/make.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/make.nix
@@ -1,4 +1,8 @@
-{ mkDerivation, make-rules }:
+{
+  lib,
+  mkDerivation,
+  make-rules,
+}:
 
 mkDerivation {
   path = "usr.bin/make";
@@ -12,4 +16,6 @@ mkDerivation {
     make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
   '';
   extraPaths = [ "share/mk" ];
+
+  meta.platforms = lib.platforms.netbsd;
 }
