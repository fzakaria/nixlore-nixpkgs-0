From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] msedit: use system zstd
Date: Sun, 08 Nov 2026 11:14:55 +0000
Message-ID: <584906.patch.44de0d4269c9@nixpkgs.nixlore.dev>
In-Reply-To: <584906@nixpkgs.nixlore.dev>
References: <584906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584906/commits/44de0d4269c91a030276c50b09b2f6b632791e47
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ms/msedit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
index 631f5d34af98..41058c17fdf7 100644
--- a/pkgs/by-name/ms/msedit/package.nix
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -6,6 +6,8 @@
   versionCheckHook,
   nix-update-script,
   icu76,
+  pkg-config,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "msedit";
@@ -32,8 +34,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     EDIT_CFG_ICU_RENAMING_VERSION = 76;
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     icu76
+    zstd
   ];
 
   # https://github.com/microsoft/edit/blob/f8bea2be191d00baa2a4551817541ea3f8c5b03e/src/icu.rs#L834
