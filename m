From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencode-desktop: fix signature on darwin
Date: Sun, 01 Nov 2026 09:49:59 +0000
Message-ID: <581680.patch.b973c6eff0ca@nixpkgs.nixlore.dev>
In-Reply-To: <581680@nixpkgs.nixlore.dev>
References: <581680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581680/commits/b973c6eff0ca9999e380af7249683c6af594e148
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #580093
---
 pkgs/by-name/op/opencode-desktop/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 5c3e5132813d..1322ec17676c 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -3,7 +3,6 @@
   autoPatchelfHook,
   bun,
   copyDesktopItems,
-  darwin,
   electron_44,
   lib,
   makeBinaryWrapper,
@@ -11,6 +10,7 @@
   models-dev,
   nodejs,
   opencode,
+  rcodesign,
   stdenv,
   stdenvNoCC,
   writableTmpDirAsHomeHook,
@@ -65,7 +65,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
     actool
-    darwin.autoSignDarwinBinariesHook
   ]
   ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
     autoPatchelfHook
@@ -195,6 +194,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     "Applications/OpenCode.app/Contents/MacOS"
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ${lib.getExe rcodesign} sign "$out/Applications/OpenCode.app"
+  '';
+
   meta = {
     description = "AI coding agent desktop client";
     homepage = "https://opencode.ai";
