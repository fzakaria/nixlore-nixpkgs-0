From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netbsd.make: set meta.platforms to netbsd
Date: Sun, 06 Dec 2026 20:33:41 +0000
Message-ID: <598446.patch.26cd0b5b721a@nixpkgs.nixlore.dev>
In-Reply-To: <598446@nixpkgs.nixlore.dev>
References: <598446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598446/commits/26cd0b5b721a9bb4810a5020a06a74c4669d795b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package never worked on x86_64-linux
see https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.make.x86_64-linux/all

(cherry picked from commit dcae4331101eeb4609e16dd92cd659481725f873)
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
