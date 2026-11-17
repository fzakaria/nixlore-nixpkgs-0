From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zlsplitter: add nix-update-script
Date: Tue, 17 Nov 2026 12:14:29 +0000
Message-ID: <589490.patch.b5ae3941716e@nixpkgs.nixlore.dev>
In-Reply-To: <589490@nixpkgs.nixlore.dev>
References: <589490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589490/commits/b5ae3941716e08177776bfc90329e9c56203a93c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/zl/zlsplitter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
index 903c46eff8ee..9caef5324e9b 100644
--- a/pkgs/by-name/zl/zlsplitter/package.nix
+++ b/pkgs/by-name/zl/zlsplitter/package.nix
@@ -2,6 +2,7 @@
   lib,
   clangStdenv,
   fetchFromGitHub,
+  nix-update-script,
 
   # nativeBuildInputs
   cmake,
@@ -106,6 +107,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://zl-audio.github.io/plugins/zlsplitter/";
     description = "Versatile splitter plugin for VST3, LV2 and standalone";
