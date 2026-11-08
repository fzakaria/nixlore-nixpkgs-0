From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgrep: 1.2.6 -> 1.2.7
Date: Sun, 08 Nov 2026 18:42:23 +0000
Message-ID: <585042.patch.ed49b6fe6b70@nixpkgs.nixlore.dev>
In-Reply-To: <585042@nixpkgs.nixlore.dev>
References: <585042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585042/commits/ed49b6fe6b7063b43aa1f20e988f50c58c050f38
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/tgrep/compare/v1.2.6...v1.2.7

Changelog: https://github.com/microsoft/tgrep/releases/tag/v1.2.7
---
 pkgs/by-name/tg/tgrep/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index decf6c75b26b..66905edbfed8 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -6,11 +6,13 @@
   gitMinimal,
   nix-update-script,
   stdenv,
+  pkg-config,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.2.6";
+  version = "1.2.7";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -18,10 +20,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nVi/nx6VGnFdh9WQayoEs+R1j0kjui57wSM0OJqsFpI=";
+    hash = "sha256-Ux5oA86H+MR3uJszdVpkn4hJ0eBZgdwenNhVFvpngYg=";
   };
 
-  cargoHash = "sha256-P7d0tx/NhCalOV3Tx+eSVbbCnMbFLigtbbJpA6S5Ypo=";
+  cargoHash = "sha256-a4evdc/1RRoe1BPPLDKTekSUwfYcNjrlQU7Jf67/Wys=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
