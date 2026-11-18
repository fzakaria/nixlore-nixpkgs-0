From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solarus-quest-editor: fix build with Qt 6.12
Date: Wed, 18 Nov 2026 15:06:48 +0000
Message-ID: <589951.patch.13b71f4d2410@nixpkgs.nixlore.dev>
In-Reply-To: <589951@nixpkgs.nixlore.dev>
References: <589951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589951/commits/13b71f4d2410065d5f6382427f23fb4ecb4ddd1c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/so/solarus-quest-editor/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/so/solarus-quest-editor/package.nix b/pkgs/by-name/so/solarus-quest-editor/package.nix
index 2d9104670539..dae3e4fd561c 100644
--- a/pkgs/by-name/so/solarus-quest-editor/package.nix
+++ b/pkgs/by-name/so/solarus-quest-editor/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   qlementine,
   cmake,
   ninja,
@@ -23,6 +24,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = solarus.src + "/editor";
 
+  patches = [
+    # Fix build with Qt 6.12, remove with the next release
+    # https://gitlab.com/solarus-games/solarus/-/merge_requests/1758
+    (fetchpatch {
+      url = "https://gitlab.com/solarus-games/solarus/-/commit/e0eca6af65f7a96951d23fb3108489d08aed5825.patch";
+      relative = "editor";
+      excludes = [ "changelog.md" ];
+      hash = "sha256-fQqTTbieccS0CgSfq3Vh8j8JwDN9zaWC9YjmxcyE3AY=";
+    })
+  ];
+
   strictDeps = true;
   nativeBuildInputs = [
     cmake
