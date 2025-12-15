From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix escaping in documentation helper shell
Date: Mon, 15 Dec 2025 08:27:51 +0000
Message-ID: <470957.patch.14699ab9b625@nixpkgs.nixlore.dev>
In-Reply-To: <470957@nixpkgs.nixlore.dev>
References: <470957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470957/commits/14699ab9b625543291c1eddb072726bebc7187c3
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/package.nix | 2 +-
 nixos/doc/manual/shell.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 18830462b870..73d5ccaa1f04 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -157,7 +157,7 @@ stdenvNoCC.mkDerivation (
             buildArgs = toString ../.;
             open = "/share/doc/nixpkgs/index.html";
           };
-          nixos-render-docs-redirects' = writeShellScriptBin "redirects" "${lib.getExe nixos-render-docs-redirects} --file ${toString ../redirects.json} $@";
+          nixos-render-docs-redirects' = writeShellScriptBin "redirects" ''${lib.getExe nixos-render-docs-redirects} --file '${toString ../redirects.json}' "$@"'';
         in
         mkShellNoCC {
           packages = [
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index 6e9d253e4718..d8bf715b5e51 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -10,7 +10,7 @@ let
     buildArgs = ''${toString ../../release.nix} -A manualHTML.${builtins.currentSystem}'';
     open = "/${outputPath}/${indexPath}";
   };
-  nixos-render-docs-redirects = pkgs.writeShellScriptBin "redirects" "${pkgs.lib.getExe pkgs.nixos-render-docs-redirects} --file ${toString ./redirects.json} $@";
+  nixos-render-docs-redirects = pkgs.writeShellScriptBin "redirects" ''${pkgs.lib.getExe pkgs.nixos-render-docs-redirects} --file '${toString ./redirects.json}' "$@"'';
 in
 pkgs.mkShellNoCC {
   packages = [
