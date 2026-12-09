From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libvirt: remove obsolete substitution
Date: Wed, 09 Dec 2026 22:30:07 +0000
Message-ID: <600058.patch.6387369d264e@nixpkgs.nixlore.dev>
In-Reply-To: <600058@nixpkgs.nixlore.dev>
References: <600058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600058/commits/6387369d264e931b2f7a7e3e9c01ad0136c82a22
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libvirt/libvirt/commit/a3977c246ea63224443bafc602f891d76ed37979
---
 pkgs/by-name/li/libvirt/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index fd251c221873..5840f2db2906 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -275,9 +275,6 @@ stdenv.mkDerivation rec {
         --replace "gmake" "make" \
         --replace "ggrep" "grep"
 
-      substituteInPlace src/util/virpolkit.h \
-        --replace '"/usr/bin/pkttyagent"' '"${if isLinux then polkit.bin else "/usr"}/bin/pkttyagent"'
-
       substituteInPlace src/util/virpci.c \
          --replace '/lib/modules' '${
            if isLinux then "/run/booted-system/kernel-modules" else ""
