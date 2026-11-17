From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] zlcompressor: add updateScript
Date: Tue, 17 Nov 2026 12:14:26 +0000
Message-ID: <589490.patch.d250cb629024@nixpkgs.nixlore.dev>
In-Reply-To: <589490@nixpkgs.nixlore.dev>
References: <589490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589490/commits/d250cb62902400aebabded5aa68a2d3281fd3842
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/zl/zlcompressor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index d591491ea00d..99699715fa18 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -2,6 +2,7 @@
   lib,
   clangStdenv,
   fetchFromGitHub,
+  nix-update-script,
 
   # nativeBuildInputs
   cmake,
@@ -122,6 +123,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://zl-audio.github.io/plugins/zlcompressor/";
     description = "Versatile compressor plugin for VST3, LV2 and standalone";
