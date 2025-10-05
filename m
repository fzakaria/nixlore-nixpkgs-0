From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ci/treefmt: add nixf-diagnose
Date: Sun, 05 Oct 2025 11:03:30 +0000
Message-ID: <448813.patch.2f6da601055d@nixpkgs.nixlore.dev>
In-Reply-To: <448813@nixpkgs.nixlore.dev>
References: <448813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448813/commits/2f6da601055d2cac0091cf36664957c606fca5cc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently has plenty of failures, so we disable many checks. We can
now start working towards fixing these rules 1-by-1.

(cherry picked from commit 6f066d934bc49b4caf1d181620e40a9e890fca7d)
---
 ci/default.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/ci/default.nix b/ci/default.nix
index 19229e85414e..629d798831e5 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -87,6 +87,31 @@ let
           "pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml"
         ];
 
+        programs.nixf-diagnose.enable = true;
+        settings.formatter.nixf-diagnose = {
+          # Ensure nixfmt cleans up after nixf-diagnose.
+          priority = -1;
+          options = [
+            "--auto-fix"
+            # Rule names can currently be looked up here:
+            # https://github.com/nix-community/nixd/blob/main/libnixf/src/Basic/diagnostic.py
+            # TODO: Remove the following and fix things.
+            "--ignore=parse-redundant-paren"
+            "--ignore=sema-extra-rec"
+            "--ignore=sema-extra-with"
+            "--ignore=sema-unused-def-lambda-noarg-formal"
+            "--ignore=sema-unused-def-lambda-witharg-arg"
+            "--ignore=sema-unused-def-lambda-witharg-formal"
+            "--ignore=sema-unused-def-let"
+            # Keep this rule, because we have `lib.or`.
+            "--ignore=or-identifier"
+          ];
+          excludes = [
+            # https://github.com/nix-community/nixd/issues/708
+            "nixos/maintainers/scripts/azure-new/examples/basic/system.nix"
+          ];
+        };
+
         settings.formatter.editorconfig-checker = {
           command = "${pkgs.lib.getExe pkgs.editorconfig-checker}";
           options = [ "-disable-indent-size" ];
