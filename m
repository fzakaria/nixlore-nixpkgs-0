From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: install shell completion
Date: Tue, 10 Mar 2026 22:23:17 +0000
Message-ID: <498649.patch.b4365d55f209@nixpkgs.nixlore.dev>
In-Reply-To: <498649@nixpkgs.nixlore.dev>
References: <498649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498649/commits/b4365d55f209ac1f8c8051385e4799554d80be56
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HM does:

====
source <(${getExe cfg.package} --zsh)
====

Maybe we can avoid calling the executable ?
---
 pkgs/by-name/fz/fzf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fz/fzf/package.nix b/pkgs/by-name/fz/fzf/package.nix
index 65bc75874c9d..40f70b30363d 100644
--- a/pkgs/by-name/fz/fzf/package.nix
+++ b/pkgs/by-name/fz/fzf/package.nix
@@ -66,6 +66,9 @@ buildGoModule (finalAttrs: {
     # Install shell integrations
     install -D shell/* -t $out/share/fzf/
 
+    # Install shell completions
+    installShellCompletion --zsh --name _fzf shell/completion.zsh
+
     cat <<SCRIPT > $out/bin/fzf-share
     #!${runtimeShell}
     # Run this script to find the fzf shared folder where all the shell
