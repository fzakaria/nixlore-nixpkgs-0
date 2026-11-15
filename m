From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] netbsd.locale: set meta.platforms to netbsd
Date: Sun, 15 Nov 2026 13:21:20 +0000
Message-ID: <588598.patch.64226f59eded@nixpkgs.nixlore.dev>
In-Reply-To: <588598@nixpkgs.nixlore.dev>
References: <588598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588598/commits/64226f59ededf873945b76bf5c7f7e08fda2c33e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package never worked on x86_64-linux
see https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.locale.x86_64-linux/all
---
 pkgs/os-specific/bsd/netbsd/pkgs/locale/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/locale/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/locale/package.nix
index e3e06ba1a152..771335f668aa 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/locale/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/locale/package.nix
@@ -1,7 +1,9 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "usr.bin/locale";
   patches = [ ./locale.patch ];
   env.NIX_CFLAGS_COMPILE = "-DYESSTR=__YESSTR -DNOSTR=__NOSTR";
+
+  meta.platforms = lib.platforms.netbsd;
 }
