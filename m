From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-desktop: fix loongarch64-linux build
Date: Sat, 05 Dec 2026 17:15:03 +0000
Message-ID: <598029.patch.4880cee9b9e4@nixpkgs.nixlore.dev>
In-Reply-To: <598029@nixpkgs.nixlore.dev>
References: <598029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598029/commits/4880cee9b9e4dd12702e9cde2c674d615707c48e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-desktop/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
index 401f1a185797..e7fe70ad3b12 100644
--- a/pkgs/by-name/ci/cinnamon-desktop/package.nix
+++ b/pkgs/by-name/ci/cinnamon-desktop/package.nix
@@ -23,6 +23,9 @@
   libxkbfile,
   wrapGAppsHook3,
   glib,
+  # bubblewrap sandbox is only supported on x86_64 and aarch64
+  # https://github.com/linuxmint/cinnamon-desktop/blob/e8066dc2bfb7d115636516f3ec2ed76be4ecc088/meson.build#L53
+  enableBubblewrap ? stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -83,6 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
     sed "s|/usr/share|/run/current-system/sw/share|g" -i ./schemas/* # NOTE: unless this causes a circular dependency, we could link it to cinnamon/share/cinnamon
   '';
 
+  mesonFlags = [
+    (lib.mesonEnable "bubblewrap" enableBubblewrap)
+  ];
+
   meta = {
     homepage = "https://github.com/linuxmint/cinnamon-desktop";
     description = "Library and data for various Cinnamon modules";
