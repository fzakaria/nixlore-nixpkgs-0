From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wlrobs: unstable-2024-12-24 -> 0-unstable-2026-08-16
Date: Sun, 06 Dec 2026 14:32:35 +0000
Message-ID: <598327.patch.f763cafd66f7@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327/commits/f763cafd66f729fd9248f1862776df64ad175146
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/wlrobs/package.nix     | 31 +++++++++++++++++--
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
index b14eaddd71fd..ab614c1eb651 100644
--- a/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
@@ -8,11 +8,15 @@
   wayland,
   obs-studio,
   libx11,
+  writeShellScript,
+  mercurial,
+  common-updater-scripts,
+  coreutils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wlrobs";
-  version = "unstable-2024-12-24";
+  version = "1.2-unstable-2026-08-16";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,8 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     vc = "hg";
     owner = "~scoopta";
     repo = "wlrobs";
-    rev = "b8668b4d6d6d33e3de86ce3fa4331249bc0abc8b";
-    hash = "sha256-gqGnDrfID5hTcpX3EkSGg4yDwa/ZKCQCqJ3feq44I1I=";
+    rev = "dfb08ebd23651abac8bd4aa179f1295ad3bc4fd5";
+    hash = "sha256-cgP3APnH0ijAYI9QE0OTLEDjKTQD3nl0dSYfGrixuPg=";
   };
 
   nativeBuildInputs = [
@@ -36,6 +40,27 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
   ];
 
+  passthru.updateScript = writeShellScript "update-wlrobs" ''
+    set -euo pipefail
+    export PATH=${
+      lib.makeBinPath [
+        mercurial
+        common-updater-scripts
+        coreutils
+      ]
+    }
+
+    tmp=$(mktemp -d)
+    trap 'rm -rf "$tmp"' EXIT
+
+    hg clone --noupdate --quiet ${finalAttrs.meta.homepage} "$tmp/repo"
+    rev=$(hg log -R "$tmp/repo" -r default -T '{node}')
+    date=$(hg log -R "$tmp/repo" -r default -T '{date|shortdate}')
+    tag=$(hg log -R "$tmp/repo" -r default -T '{latesttag}')
+
+    update-source-version "''${UPDATE_NIX_ATTR_PATH:-obs-studio-plugins.wlrobs}" "''${tag#v}-unstable-$date" --rev="$rev"
+  '';
+
   meta = {
     description = "Obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";
     homepage = "https://hg.sr.ht/~scoopta/wlrobs";
