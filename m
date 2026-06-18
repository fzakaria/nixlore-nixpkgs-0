From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewalld: remove -gui only files
Date: Thu, 18 Jun 2026 14:13:20 +0000
Message-ID: <532995.patch.5701c8c01e48@nixpkgs.nixlore.dev>
In-Reply-To: <532995@nixpkgs.nixlore.dev>
References: <532995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532995/commits/5701c8c01e4893a17dcef2af0ed9a18cc7868532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files refer to firewall-{applet,config} which are only present in
firewalld-gui.

(cherry picked from commit 31cd69e9e28204ce03a7e7b5692bdf43065169da)
---
 pkgs/by-name/fi/firewalld/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 0d7e5ea21f23..6e3e18fcb0d2 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -132,6 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (!withGui) ''
     rm $out/bin/firewall-{applet,config}
+    rm $out/etc/xdg/autostart/firewall-applet.desktop
+    rm $out/share/applications/firewall-config.desktop
+    rm $out/share/metainfo/org.firewalld.firewall-config.metainfo.xml
   '';
 
   dontWrapGApps = true;
