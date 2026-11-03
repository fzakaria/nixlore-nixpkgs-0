From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sops: fix zsh tab completion of file arguments
Date: Tue, 03 Nov 2026 04:10:27 +0000
Message-ID: <582540.patch.6218cdc1f478@nixpkgs.nixlore.dev>
In-Reply-To: <582540@nixpkgs.nixlore.dev>
References: <582540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582540/commits/6218cdc1f478571a7e8ca1eb2a86a6b3651cc7bb
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/so/sops/zsh_autocomplete | 34 ++++++++++-----------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/so/sops/zsh_autocomplete b/pkgs/by-name/so/sops/zsh_autocomplete
index 1569af633dc8..8244bbb637f0 100644
--- a/pkgs/by-name/so/sops/zsh_autocomplete
+++ b/pkgs/by-name/so/sops/zsh_autocomplete
@@ -1,25 +1,17 @@
 #compdef sops
 
-## based on https://github.com/urfave/cli/blob/v2.3.0/autocomplete/zsh_autocomplete
+local -a opts
+local cur=${words[CURRENT]}
+local ret=1
 
-_cli_zsh_autocomplete() {
+if [[ $cur == -* ]]; then
+  opts=("${(@f)$(_CLI_ZSH_AUTOCOMPLETE_HACK=1 ${words[1,CURRENT-1]} $cur --generate-bash-completion)}")
+  _describe 'flags' opts && ret=0
+else
+  opts=("${(@f)$(_CLI_ZSH_AUTOCOMPLETE_HACK=1 ${words[1,CURRENT-1]} --generate-bash-completion)}")
+  opts=(${opts:#-*})
+  (( $#opts )) && _describe 'commands' opts && ret=0
+  _files && ret=0
+fi
 
-  local -a opts
-  local cur
-  cur=${words[-1]}
-  if [[ "$cur" == "-"* ]]; then
-    opts=("${(@f)$(_CLI_ZSH_AUTOCOMPLETE_HACK=1 ${words[@]:0:#words[@]-1} ${cur} --generate-bash-completion)}")
-  else
-    opts=("${(@f)$(_CLI_ZSH_AUTOCOMPLETE_HACK=1 ${words[@]:0:#words[@]-1} --generate-bash-completion)}")
-  fi
-
-  if [[ "${opts[1]}" != "" ]]; then
-    _describe 'values' opts
-  else
-    _files
-  fi
-
-  return
-}
-
-compdef _cli_zsh_autocomplete sops
+return ret
