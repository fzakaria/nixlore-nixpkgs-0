From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] netbsd.libterminfo: set meta.platforms to netbsd
Date: Sun, 15 Nov 2026 13:21:19 +0000
Message-ID: <588598.patch.021dd7dffbdc@nixpkgs.nixlore.dev>
In-Reply-To: <588598@nixpkgs.nixlore.dev>
References: <588598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588598/commits/021dd7dffbdcf9db98b7c55891e23da07c28f0ea
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package never worked on x86_64-linux
see https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.libterminfo.x86_64-linux/all
---
 pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix
index c02410a52ed2..abfe85e5c506 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -41,4 +42,6 @@ mkDerivation {
     make -C $BSDSRCDIR/share/terminfo $makeFlags BINDIR=$out/share install
   '';
   extraPaths = [ "share/terminfo" ];
+
+  meta.platforms = lib.platforms.netbsd;
 }
