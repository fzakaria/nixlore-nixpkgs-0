From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: remove dead code used by dropped pnpm_8
Date: Sat, 05 Sep 2026 00:29:43 +0000
Message-ID: <560057.patch.292961bc740d@nixpkgs.nixlore.dev>
In-Reply-To: <560057@nixpkgs.nixlore.dev>
References: <560057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560057/commits/292961bc740de6c5b4ea6dbe64a73e1031441266
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/generic.nix | 28 +++++++------------------
 1 file changed, 7 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 9de5e0ab6bef..7fd243c2126b 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -69,27 +69,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
-  postInstall =
-    if lib.toInt (lib.versions.major version) < 9 then
-      ''
-        export HOME="$PWD"
-        node $out/bin/pnpm install-completion bash
-        node $out/bin/pnpm install-completion fish
-        node $out/bin/pnpm install-completion zsh
-        sed -i '1 i#compdef pnpm' .config/tabtab/zsh/pnpm.zsh
-        installShellCompletion \
-          .config/tabtab/bash/pnpm.bash \
-          .config/tabtab/fish/pnpm.fish \
-          .config/tabtab/zsh/pnpm.zsh
-      ''
-    else
-      ''
-        node $out/bin/pnpm completion bash >pnpm.bash
-        node $out/bin/pnpm completion fish >pnpm.fish
-        node $out/bin/pnpm completion zsh >pnpm.zsh
-        sed -i '1 i#compdef pnpm' pnpm.zsh
-        installShellCompletion pnpm.{bash,fish,zsh}
-      '';
+  postInstall = ''
+    node $out/bin/pnpm completion bash >pnpm.bash
+    node $out/bin/pnpm completion fish >pnpm.fish
+    node $out/bin/pnpm completion zsh >pnpm.zsh
+    sed -i '1 i#compdef pnpm' pnpm.zsh
+    installShellCompletion pnpm.{bash,fish,zsh}
+  '';
 
   passthru =
     let
