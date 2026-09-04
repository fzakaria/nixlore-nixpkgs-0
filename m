From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bash: make startup guards nounset-safe
Date: Fri, 04 Sep 2026 23:12:38 +0000
Message-ID: <560032.patch.187148ce9edf@nixpkgs.nixlore.dev>
In-Reply-To: <560032@nixpkgs.nixlore.dev>
References: <560032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560032/commits/187148ce9edfce9ff9e60d56ff0eb0cda18d17ff
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated profile and bashrc are valid to source after a caller enables nounset. Guard their optional one-shot markers and prompt environment before expansion while keeping the existing shell configuration contract unchanged.

Assisted-by: OpenAI Codex (gpt-5.6-sol; gpt-5.6-luna)
---
 nixos/modules/programs/bash/bash.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 526f89a00c6a..7b703bfcf7ac 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -77,16 +77,16 @@ in
       promptInit = lib.mkOption {
         default = ''
           # Provide a nice prompt if the terminal supports it.
-          if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
+          if [ "''${TERM:-}" != "dumb" ] || [ -n "''${INSIDE_EMACS:-}" ]; then
             PROMPT_COLOR="1;31m"
             ((UID)) && PROMPT_COLOR="1;32m"
-            if [ -n "$INSIDE_EMACS" ]; then
+            if [ -n "''${INSIDE_EMACS:-}" ]; then
               # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
               PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
             else
               PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\\$\[\033[0m\] "
             fi
-            if test "$TERM" = "xterm"; then
+            if test "''${TERM:-}" = "xterm"; then
               PS1="\[\033]2;\h:\u:\w\007\]$PS1"
             fi
           fi
@@ -131,7 +131,7 @@ in
       shellAliases = builtins.mapAttrs (name: lib.mkDefault) cfge.shellAliases;
 
       shellInit = ''
-        if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]; then
+        if [ -z "''${__NIXOS_SET_ENVIRONMENT_DONE:-}" ]; then
             . ${config.system.build.setEnvironment}
         fi
 
@@ -158,7 +158,7 @@ in
       # This file is read for login shells.
 
       # Only execute this file once per shell.
-      if [ -n "$__ETC_PROFILE_SOURCED" ]; then return; fi
+      if [ -n "''${__ETC_PROFILE_SOURCED:-}" ]; then return; fi
       __ETC_PROFILE_SOURCED=1
 
       # Prevent this file from being sourced by interactive non-login child shells.
@@ -181,18 +181,18 @@ in
       # /etc/bashrc: DO NOT EDIT -- this file has been generated automatically.
 
       # Only execute this file once per shell.
-      if [ -n "$__ETC_BASHRC_SOURCED" ] || [ -n "$NOSYSBASHRC" ]; then return; fi
+      if [ -n "''${__ETC_BASHRC_SOURCED:-}" ] || [ -n "''${NOSYSBASHRC:-}" ]; then return; fi
       __ETC_BASHRC_SOURCED=1
 
       # If the profile was not loaded in a parent process, source
       # it.  But otherwise don't do it because we don't want to
       # clobber overridden values of $PATH, etc.
-      if [ -z "$__ETC_PROFILE_DONE" ]; then
+      if [ -z "''${__ETC_PROFILE_DONE:-}" ]; then
           . /etc/profile
       fi
 
       # We are not always an interactive shell.
-      if [ -n "$PS1" ]; then
+      if [ -n "''${PS1:-}" ]; then
           ${cfg.interactiveShellInit}
       fi
 
@@ -206,7 +206,7 @@ in
       # /etc/bash_logout: DO NOT EDIT -- this file has been generated automatically.
 
       # Only execute this file once per shell.
-      if [ -n "$__ETC_BASHLOGOUT_SOURCED" ] || [ -n "$NOSYSBASHLOGOUT" ]; then return; fi
+      if [ -n "''${__ETC_BASHLOGOUT_SOURCED:-}" ] || [ -n "''${NOSYSBASHLOGOUT:-}" ]; then return; fi
       __ETC_BASHLOGOUT_SOURCED=1
 
       ${cfg.logout}
