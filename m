From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] budgie-media-player-applet: Support budgie-desktop 10.9.4
Date: Sun, 09 Nov 2025 15:33:08 +0000
Message-ID: <460083.patch.243bf5509c8e@nixpkgs.nixlore.dev>
In-Reply-To: <460083@nixpkgs.nixlore.dev>
References: <460083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460083/commits/243bf5509c8ed67d73b7e697798f9534b59d58ba
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to budgie-2.0.
---
 .../bu/budgie-media-player-applet/package.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
index 9e2f0419ae0c..4e42ee0e6482 100644
--- a/pkgs/by-name/bu/budgie-media-player-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
@@ -43,12 +43,18 @@ stdenv.mkDerivation (finalAttrs: {
     requests
   ];
 
+  mesonFlags = [
+    # The meson option actually enables libpeas2 support
+    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
+    "-Dfor-wayland=true"
+  ];
+
   postPatch = ''
     substituteInPlace meson.build --replace-fail "/usr" "$out"
 
-    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
-    substituteInPlace budgie-media-player-applet.plugin.in \
-      --replace-fail "Loader=@PYTHON@" "Loader=python"
+    # https://github.com/zalesyc/budgie-media-player-applet/issues/25
+    substituteInPlace src/{applet,testWin,Popover,BudgieMediaPlayer}.py \
+      --replace-fail "gi.require_version('Budgie', '1.0')" "gi.require_version('Budgie', '2.0')"
   '';
 
   postFixup = ''
