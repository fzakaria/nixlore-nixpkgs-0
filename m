From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove meta = with lib; remainings
Date: Tue, 10 Feb 2026 14:51:12 +0000
Message-ID: <489112.patch.f93c684739bd@nixpkgs.nixlore.dev>
In-Reply-To: <489112@nixpkgs.nixlore.dev>
References: <489112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489112/commits/f93c684739bd099195801737cc92c4a73f71cd34
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grok-cli/package.nix          | 2 +-
 pkgs/by-name/re/remark42/package.nix          | 8 ++++----
 pkgs/by-name/st/steam-art-manager/package.nix | 6 +++---
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/grok-cli/package.nix b/pkgs/by-name/gr/grok-cli/package.nix
index 8c2455771374..1b2ab1a32e3a 100644
--- a/pkgs/by-name/gr/grok-cli/package.nix
+++ b/pkgs/by-name/gr/grok-cli/package.nix
@@ -35,7 +35,7 @@ buildNpmPackage rec {
     description = "AI agent CLI powered by Grok";
     homepage = "https://github.com/superagent-ai/grok-cli";
     license = lib.licenses.mit;
-    maintainers = with lib; [ maintainers.madebydamo ];
+    maintainers = with lib.maintainers; [ madebydamo ];
     mainProgram = "grok";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
index 77595ef28e4a..df1192589b50 100644
--- a/pkgs/by-name/re/remark42/package.nix
+++ b/pkgs/by-name/re/remark42/package.nix
@@ -95,12 +95,12 @@ buildGoModule (finalAttrs: {
     version = "v${finalAttrs.version}";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Self-hosted comment engine that embeds a statically built frontend";
     homepage = "https://remark42.com/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "remark42";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ janhencic ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ janhencic ];
   };
 })
diff --git a/pkgs/by-name/st/steam-art-manager/package.nix b/pkgs/by-name/st/steam-art-manager/package.nix
index ef4318bac5fc..24d62fe95ab5 100644
--- a/pkgs/by-name/st/steam-art-manager/package.nix
+++ b/pkgs/by-name/st/steam-art-manager/package.nix
@@ -24,11 +24,11 @@ appimageTools.wrapType2 {
       --replace 'Icon=Steam Art Manager' 'Icon=steam-art-manager'
   '';
 
-  meta = with lib; {
+  meta = {
     description = "A tool to manage and change Steam library artwork";
     homepage = "https://github.com/Tormak9970/Steam-Art-Manager";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ adam-tj ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ adam-tj ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "steam-art-manager";
   };
