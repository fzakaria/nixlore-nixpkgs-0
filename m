From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] netbsd.man: set meta.platforms to netbsd
Date: Sun, 06 Dec 2026 20:33:42 +0000
Message-ID: <598446.patch.06d42be600eb@nixpkgs.nixlore.dev>
In-Reply-To: <598446@nixpkgs.nixlore.dev>
References: <598446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598446/commits/06d42be600eb262fd489655ba99bcf62cd288f80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package never worked on x86_64-linux
see https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.man.x86_64-linux/all

(cherry picked from commit ee382888b17ca8c7161ebd6c71a505d91fe4f107)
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
