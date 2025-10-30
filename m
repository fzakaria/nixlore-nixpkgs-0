From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] config.{allow,block}listedLicenses: switch to types.raw to prevent infinite recursion
Date: Thu, 30 Oct 2025 16:44:04 +0000
Message-ID: <457038.patch.cbca9eba8a26@nixpkgs.nixlore.dev>
In-Reply-To: <457038@nixpkgs.nixlore.dev>
References: <457038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457038/commits/cbca9eba8a26153c85dfa2fd58ce7abb0eb13391
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/top-level/config.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index bf9419571158..68f59038d572 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -235,7 +235,10 @@ let
         `allowUnfree` is enabled. It is not a generic allowlist for all types of licenses.
       '';
       default = [ ];
-      type = types.listOf (types.attrsOf types.anything);
+      # NOTE: The type should be `types.listOf (types.attrsOf types.anything)` -- however, this causes infinite
+      # recursion when `config` is a function because bootstrapping the package set requires evaluating licenses.
+      # For now, we use types.raw, the same type used by `freeformType`.
+      type = types.raw;
       example = literalExpression ''
         with lib.licenses; [
           amd
@@ -250,7 +253,10 @@ let
         applies to all licenses.
       '';
       default = [ ];
-      type = types.listOf (types.attrsOf types.anything);
+      # NOTE: The type should be `types.listOf (types.attrsOf types.anything)` -- however, this causes infinite
+      # recursion when `config` is a function because bootstrapping the package set requires evaluating licenses.
+      # For now, we use types.raw, the same type used by `freeformType`.
+      type = types.raw;
       example = literalExpression ''
         with lib.licenses; [
           agpl3Only
