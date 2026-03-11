From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clevis: add missing dependency, remove unnecessary global dep
Date: Wed, 11 Mar 2026 06:12:46 +0000
Message-ID: <498734.patch.c6a1ae5e1286@nixpkgs.nixlore.dev>
In-Reply-To: <498734@nixpkgs.nixlore.dev>
References: <498734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498734/commits/c6a1ae5e12869a0725883414ecb11e34afaa9735
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clevis` depends on `curl`. In practice, this worked in initrd because
we added `curl` as a "global" dependency. While that worked, it feels
less "correct" to me than the approach here.
---
 nixos/modules/system/boot/clevis.nix | 1 -
 pkgs/by-name/cl/clevis/package.nix   | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
index 9ac8496297f2..be6615bbc439 100644
--- a/nixos/modules/system/boot/clevis.nix
+++ b/nixos/modules/system/boot/clevis.nix
@@ -106,7 +106,6 @@ in
       systemd = {
         extraBin = lib.mkIf systemd.enable {
           clevis = "${cfg.package}/bin/clevis";
-          curl = "${pkgs.curl}/bin/curl";
         };
 
         storePaths = lib.mkIf systemd.enable [
diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index 5bb66c74b6c5..a24f17a01612 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       includeIntoPath = [
         coreutils
         cryptsetup
+        curl
         gnugrep
         gnused
         jose
