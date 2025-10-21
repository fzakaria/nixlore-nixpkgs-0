From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bcachefs-tools: fix versionCheckHook
Date: Tue, 21 Oct 2025 14:40:54 +0000
Message-ID: <454223.patch.17f553a81338@nixpkgs.nixlore.dev>
In-Reply-To: <454223@nixpkgs.nixlore.dev>
References: <454223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454223/commits/17f553a813387d5e53a73684507d8bf69d00dc5b
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be reverted once/if https://github.com/NixOS/nixpkgs/pull/454228 is merged to release-25.05.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 80dd6ac01d90..51447b0585b8 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     udevCheckHook
     versionCheckHook
   ];
+  versionCheckProgram = "${placeholder "out"}/bin/bcachefs";
   versionCheckProgramArg = "version";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
