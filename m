From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libgudev: disable test-gudevdevice
Date: Thu, 23 Apr 2026 16:24:08 +0000
Message-ID: <512827.patch.ad206845cc35@nixpkgs.nixlore.dev>
In-Reply-To: <512827@nixpkgs.nixlore.dev>
References: <512827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512827/commits/ad206845cc359efc1eef48f36ad29ddefe01ab87
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works around https://gitlab.gnome.org/GNOME/libgudev/-/issues/10

This is (partial)  backport of e01ab042879d3baf93072080a3339e6b2aa8213f

Not-cherry-picked-because:  258.7 is a backported version of 259.5
---
 pkgs/by-name/li/libgudev/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libgudev/package.nix b/pkgs/by-name/li/libgudev/package.nix
index 1db56931abc0..5a673586c483 100644
--- a/pkgs/by-name/li/libgudev/package.nix
+++ b/pkgs/by-name/li/libgudev/package.nix
@@ -74,6 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
   ];
 
+  # https://gitlab.gnome.org/GNOME/libgudev/-/issues/10
+  preCheck = ''
+    mesonCheckFlagsArray=( $(meson test --list | grep -v test-gudevdevice) )
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libgudev";
