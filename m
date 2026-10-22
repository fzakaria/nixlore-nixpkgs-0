From: "yasunori0418" <yasunori.kirin0418@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipcat: fix build with rustc 1.99
Date: Thu, 22 Oct 2026 12:25:25 +0000
Message-ID: <577348.patch.c83dfe3a82d8@nixpkgs.nixlore.dev>
In-Reply-To: <577348@nixpkgs.nixlore.dev>
References: <577348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577348/commits/c83dfe3a82d8c4f9e3003fa91295f8f0e1fc6d52
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc 1.99 removed the `no_mangle_generic_items` and
`repr_transparent_non_zst_fields` lints. clipcat sets
`renamed_and_removed_lints = "deny"` in its workspace lints,
so the build fails. Apply the upstream commits that drop them.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cl/clipcat/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
index 511be5b17926..316bc037bd72 100644
--- a/pkgs/by-name/cl/clipcat/package.nix
+++ b/pkgs/by-name/cl/clipcat/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   protobuf,
   installShellFiles,
@@ -21,6 +22,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-M7B6QLyABsGoy6dbKsCx1AKEfEoDhkY/cbzGbk59TiU=";
   };
 
+  patches = [
+    # Remove lints that were removed in rustc 1.99,
+    # which fails the build with `renamed_and_removed_lints = "deny"`
+    (fetchpatch {
+      name = "drop-removed-lint.patch";
+      url = "https://github.com/xrelkd/clipcat/commit/9761d95bfa267cb1c5b28ac27c4b63572b915f04.patch";
+      hash = "sha256-ODpwBAtSCDM6M9WCxWvpl/P2DyJPNQnPj8MNEXJbbCQ=";
+    })
+    (fetchpatch {
+      name = "remove-deprecated-linter-options.patch";
+      url = "https://github.com/xrelkd/clipcat/commit/424fcef2d4e98a256d2897a2e901a9f7d28f0fd6.patch";
+      hash = "sha256-YiH0oHiEhJvfzeS6FOC+2rpCHpPXVIY0dE6vkpwicSw=";
+    })
+  ];
+
   cargoHash = "sha256-YYlNH95A2aGVWd0vw2vmTMXTA3ornCBHbcFrg59uh3I=";
 
   nativeBuildInputs = [
