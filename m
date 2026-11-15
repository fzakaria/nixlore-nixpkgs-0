From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] netbsd.man: set meta.platforms to netbsd
Date: Sun, 15 Nov 2026 13:21:22 +0000
Message-ID: <588598.patch.ee382888b17c@nixpkgs.nixlore.dev>
In-Reply-To: <588598@nixpkgs.nixlore.dev>
References: <588598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588598/commits/ee382888b17ca8c7161ebd6c71a505d91fe4f107
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package never worked on x86_64-linux
see https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.man.x86_64-linux/all
---
 pkgs/os-specific/bsd/netbsd/pkgs/man.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/man.nix b/pkgs/os-specific/bsd/netbsd/pkgs/man.nix
index 527c547fdaad..1715107458a1 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/man.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/man.nix
@@ -1,4 +1,8 @@
-{ mkDerivation, defaultMakeFlags }:
+{
+  lib,
+  mkDerivation,
+  defaultMakeFlags,
+}:
 
 mkDerivation {
   path = "share/man";
@@ -12,4 +16,6 @@ mkDerivation {
     "FILESDIR=$(out)/share"
     "MKRUMP=no" # would require to have additional path sys/rump/share/man
   ];
+
+  meta.platforms = lib.platforms.netbsd;
 }
