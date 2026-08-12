From: "Tiago Hierath" <tiagohierath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pictogrep: backport local request protection
Date: Wed, 12 Aug 2026 17:27:53 +0000
Message-ID: <551956.patch.40821018f81c@nixpkgs.nixlore.dev>
In-Reply-To: <551956@nixpkgs.nixlore.dev>
References: <551956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551956/commits/40821018f81ca76be5fa26803f6c2d69804b550c
X-GitHub-Login: tiagohierath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.6)
---
 pkgs/by-name/pi/pictogrep/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pictogrep/package.nix b/pkgs/by-name/pi/pictogrep/package.nix
index 0e80d3adee3d..2580702cd2ad 100644
--- a/pkgs/by-name/pi/pictogrep/package.nix
+++ b/pkgs/by-name/pi/pictogrep/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   copyDesktopItems,
   fetchFromGitHub,
+  fetchpatch2,
   makeDesktopItem,
   testers,
 }:
@@ -22,6 +23,14 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  patches = [
+    (fetchpatch2 {
+      name = "protect-local-server-from-cross-origin-requests.patch";
+      url = "https://github.com/tiagohierath/pictogrep/commit/24170e8921b6422b0b287edfea19df0c5bec105f.patch?full_index=1";
+      hash = "sha256-3oA5MNPLuOaFJ43a+jzQ6qE0oT1cy1PoyJJi41iEhfo=";
+    })
+  ];
+
   ldflags = [
     "-s"
     "-w"
@@ -62,7 +71,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Find local pictures using natural-language descriptions";
-    homepage = "https://github.com/tiagohierath/pictogrep";
+    homepage = "https://navylily.tv/pictogrep";
     changelog = "https://github.com/tiagohierath/pictogrep/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tiagohierath ];
