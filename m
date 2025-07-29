From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bash/git-ps1: drop the newline before the prompt
Date: Tue, 29 Jul 2025 01:07:13 +0000
Message-ID: <429233.patch.e2dcac721ceb@nixpkgs.nixlore.dev>
In-Reply-To: <429233@nixpkgs.nixlore.dev>
References: <429233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429233/commits/e2dcac721ceb61464df772463214bdff3a059d42
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/bash/git-ps1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/bash/git-ps1.nix b/nixos/modules/programs/bash/git-ps1.nix
index b5e5b1be7c08..cf9be0c17bb2 100644
--- a/nixos/modules/programs/bash/git-ps1.nix
+++ b/nixos/modules/programs/bash/git-ps1.nix
@@ -35,9 +35,9 @@ in
         ((UID)) && PROMPT_COLOR="1;32m"
         if [ -n "$INSIDE_EMACS" ]; then
           # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
-          PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w\$(__git_ps1 \" (%s)\")]\\$\[\033[0m\] "
+          PS1="\[\033[$PROMPT_COLOR\][\u@\h:\w\$(__git_ps1 \" (%s)\")]\\$\[\033[0m\] "
         else
-          PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w\$(__git_ps1 \" (%s)\")]\\$\[\033[0m\] "
+          PS1="\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w\$(__git_ps1 \" (%s)\")]\\$\[\033[0m\] "
         fi
         if test "$TERM" = "xterm"; then
           PS1="\[\033]2;\h:\u:\w\007\]$PS1"
