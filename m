From: "Samuel Huang" <hi@sgh.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode-desktop: fix darwin build
Date: Sun, 01 Nov 2026 00:55:42 +0000
Message-ID: <581607.patch.22a18ef7a567@nixpkgs.nixlore.dev>
In-Reply-To: <581607@nixpkgs.nixlore.dev>
References: <581607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581607/commits/22a18ef7a567d38154aaae5588d382dfe132b369
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 36204c4e25b3..5c3e5132813d 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -1,4 +1,5 @@
 {
+  actool,
   autoPatchelfHook,
   bun,
   copyDesktopItems,
@@ -63,6 +64,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     writableTmpDirAsHomeHook
   ]
   ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    actool
     darwin.autoSignDarwinBinariesHook
   ]
   ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
@@ -189,6 +191,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ''
     ];
 
+  stripDebugList = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    "Applications/OpenCode.app/Contents/MacOS"
+  ];
+
   meta = {
     description = "AI coding agent desktop client";
     homepage = "https://opencode.ai";
