From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] freebsd.pciconf: install configuration files
Date: Fri, 06 Mar 2026 20:16:15 +0000
Message-ID: <497339.patch.97d5cf6833a1@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/97d5cf6833a1c8e18f8dd5e8c092654eff8eb395
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
index a2e5b03d2e22..fc925e46ec09 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkDerivation,
+  pciutils,
 }:
 mkDerivation {
   path = "usr.sbin/pciconf";
@@ -11,6 +12,22 @@ mkDerivation {
     "debug"
   ];
 
+  postPatch = ''
+    cat >usr.sbin/pciconf/pathnames.h <<EOF
+    #include <paths.h>
+
+    #define	_PATH_DEVPCI	"/dev/pci"
+    #define	_PATH_PCIVDB	"$out/share/pci.ids"
+    #define	_PATH_LPCIVDB	"/red/herring"
+
+    EOF
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/misc
+    cp "${pciutils}/share/pci.ids" "$out/share/pci.ids"
+  '';
+
   meta.platorms = lib.platforms.freebsd;
   meta.mainProgram = "pciconf";
 }
