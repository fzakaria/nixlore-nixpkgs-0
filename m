From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z-lua: add install check, changelog and platforms
Date: Mon, 16 Nov 2026 15:47:09 +0000
Message-ID: <589069.patch.0aa664474761@nixpkgs.nixlore.dev>
In-Reply-To: <589069@nixpkgs.nixlore.dev>
References: <589069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589069/commits/0aa664474761cf9f6c25bac8b04fe78a110dd517
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/z-/z-lua/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/z-/z-lua/package.nix b/pkgs/by-name/z-/z-lua/package.nix
index af2518d0908f..a81ec843d6e3 100644
--- a/pkgs/by-name/z-/z-lua/package.nix
+++ b/pkgs/by-name/z-/z-lua/package.nix
@@ -34,11 +34,24 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+
+  # Generating the shell integration exercises the wrapper and the Lua interpreter
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/z.lua --init bash | grep -F "_zlua()"
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     homepage = "https://github.com/skywind3000/z.lua";
+    changelog = "https://github.com/skywind3000/z.lua/releases/tag/${finalAttrs.version}";
     description = "New cd command that helps you navigate faster by learning your habits";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ naderhaj ];
     mainProgram = "z.lua";
+    platforms = lib.platforms.all;
   };
 })
