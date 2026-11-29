From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] azahar: add versionCheckHook
Date: Sun, 29 Nov 2026 02:05:57 +0000
Message-ID: <594842.patch.70a917132b9d@nixpkgs.nixlore.dev>
In-Reply-To: <594842@nixpkgs.nixlore.dev>
References: <594842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594842/commits/70a917132b9dbcda0b37a8a882d436d639d398cc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/az/azahar/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 78dd5d894dee..d4f69e33da4f 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -30,6 +30,7 @@
   SDL2,
   soundtouch,
   stdenv,
+  versionCheckHook,
   vulkan-headers,
   vulkan-memory-allocator,
   xbyak,
@@ -200,6 +201,20 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  # bin/azahar goes through `open` on darwin, which prints nothing
+  versionCheckProgram = optionalString stdenv.hostPlatform.isDarwin "${placeholder "out"}/Applications/azahar.app/Contents/MacOS/azahar";
+  versionCheckProgramArg = "-v";
+  preVersionCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+  '';
+  versionCheckKeepEnvironment = [
+    "QT_QPA_PLATFORM"
+  ]
+  # asserts without HOME when the build user isn't in /etc/passwd
+  ++ optionals stdenv.hostPlatform.isDarwin [ "HOME" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
