From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] netbsd.locale: set meta.platforms to netbsd
Date: Sun, 06 Dec 2026 20:33:40 +0000
Message-ID: <598446.patch.2a2245fe5d2d@nixpkgs.nixlore.dev>
In-Reply-To: <598446@nixpkgs.nixlore.dev>
References: <598446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598446/commits/2a2245fe5d2d55c7897a922efb87e6fe577ff247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package never worked on x86_64-linux
see https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.locale.x86_64-linux/all

(cherry picked from commit 64226f59ededf873945b76bf5c7f7e08fda2c33e)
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
