From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: fix missing builtin directory
Date: Mon, 13 Apr 2026 07:51:50 +0000
Message-ID: <509482.patch.59a6f24fdbe0@nixpkgs.nixlore.dev>
In-Reply-To: <509482@nixpkgs.nixlore.dev>
References: <509482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509482/commits/59a6f24fdbe0e8b3859f1bdeb5710fbaf7e99205
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes the following error in neovim:

[ERROR][2026-04-13 09:35:46] ...-unwrapped-0.12.1/share/nvim/runtime/lua/vim/lsp/log.lua:151	"Failed to find the builtin folder at `/nix/store/jqp6dval182rpn5g9z8s5pql20ycy1sm-ols-dev-2026-03/bin/builtin`\nPlease ensure the `builtin` folder that ships with `ols` is located next to the `ols` binary as it is required for ols to work with builtins.\nAlternatively you can specify this path using the `OLS_BUILTIN_FOLDER` environment variable."
---
 pkgs/by-name/ol/ols/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index cf2b23c991a4..8923a725df90 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -39,7 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 ols odinfmt -t $out/bin/
-    wrapProgram $out/bin/ols --set-default ODIN_ROOT ${odin}/share
+    wrapProgram $out/bin/ols \
+      --set-default ODIN_ROOT ${odin}/share \
+      --set-default OLS_BUILTIN_FOLDER ${odin}/share/base/builtin
 
     runHook postInstall
   '';
