From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "config: add and document {allow,block}listedLicenses"
Date: Fri, 31 Oct 2025 19:28:29 +0000
Message-ID: <457338.patch.f6a38f9a4e93@nixpkgs.nixlore.dev>
In-Reply-To: <457338@nixpkgs.nixlore.dev>
References: <457338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457338/commits/f6a38f9a4e93843f83942b735f316ff85d495600
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f5deefd4631e6062a2b84c62f1eb6d0c1a8e4ccf.

See:

- https://github.com/NixOS/nixpkgs/pull/437723 (introduced commit)
- https://github.com/NixOS/nixpkgs/issues/456994 (reported breakage)
- https://github.com/NixOS/nixpkgs/pull/457038 (attempted fix, closed in favor of this revert)
- https://github.com/NixOS/nixpkgs/pull/457120 (fix which would require more breaking changes)
---
 pkgs/stdenv/generic/check-meta.nix |  4 ++--
 pkgs/top-level/config.nix          | 30 ------------------------------
 2 files changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index c59e92e114ea..1a3e65ea650d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -64,8 +64,8 @@ let
     in
     if envVar != "" then envVar != "0" else config.allowNonSource or true;
 
-  allowlist = config.allowlistedLicenses;
-  blocklist = config.blocklistedLicenses;
+  allowlist = config.allowlistedLicenses or config.whitelistedLicenses or [ ];
+  blocklist = config.blocklistedLicenses or config.blacklistedLicenses or [ ];
 
   areLicenseListsValid =
     if mutuallyExclusive allowlist blocklist then
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index bf9419571158..09d31a2d117c 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -229,36 +229,6 @@ let
       '';
     };
 
-    allowlistedLicenses = mkOption {
-      description = ''
-        Allow licenses that are specifically acceptable. `allowlistedLicenses` only applies to unfree licenses unless
-        `allowUnfree` is enabled. It is not a generic allowlist for all types of licenses.
-      '';
-      default = [ ];
-      type = types.listOf (types.attrsOf types.anything);
-      example = literalExpression ''
-        with lib.licenses; [
-          amd
-          wtfpl
-        ]
-      '';
-    };
-
-    blocklistedLicenses = mkOption {
-      description = ''
-        Block licenses that are specifically unacceptable. Unlike `allowlistedLicenses`, `blocklistedLicenses`
-        applies to all licenses.
-      '';
-      default = [ ];
-      type = types.listOf (types.attrsOf types.anything);
-      example = literalExpression ''
-        with lib.licenses; [
-          agpl3Only
-          gpl3Only
-        ]
-      '';
-    };
-
     cudaSupport = mkMassRebuild {
       feature = "build packages with CUDA support by default";
     };
