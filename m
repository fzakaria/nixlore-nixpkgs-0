From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: remove the unexpected key bindings
Date: Sun, 07 Dec 2025 12:15:49 +0000
Message-ID: <467061.c3621965006@nixpkgs.nixlore.dev>
In-Reply-To: <467061@nixpkgs.nixlore.dev>
References: <467061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467061#issuecomment-3621965006
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/bash-completion/completions/tv.bash b/./results/television-x86_64-linux/share/bash-completion/completions/tv.bash
index 1273398..a443547 100644
--- a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/bash-completion/completions/tv.bash
+++ b/./results/television-x86_64-linux/share/bash-completion/completions/tv.bash
@@ -131,6 +131,3 @@ tv_shell_history() {
     _enable_bracketed_paste
 }
 
-# Bind the functions to key combinations
-bind -x '"{tv_smart_autocomplete_keybinding}": tv_smart_autocomplete'
-bind -x '"{tv_shell_history_keybinding}": tv_shell_history'
diff --git a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/fish/vendor_completions.d/tv.fish b/./results/television-x86_64-linux/share/fish/vendor_completions.d/tv.fish
index e9dbf22..c63b9ca 100644
--- a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/fish/vendor_completions.d/tv.fish
+++ b/./results/television-x86_64-linux/share/fish/vendor_completions.d/tv.fish
@@ -137,7 +137,3 @@ function tv_shell_history
     commandline -f repaint
 end
 
-for mode in default insert
-    bind --mode $mode {tv_smart_autocomplete_keybinding} tv_smart_autocomplete
-    bind --mode $mode {tv_shell_history_keybinding} tv_shell_history
-end
diff --git a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/nushell/vendor/autoload/tv.nu b/./results/television-x86_64-linux/share/nushell/vendor/autoload/tv.nu
index 380df3b..34dbc07 100644
--- a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/nushell/vendor/autoload/tv.nu
+++ b/./results/television-x86_64-linux/share/nushell/vendor/autoload/tv.nu
@@ -28,32 +28,3 @@ def tv_shell_history [] {
     }
 }
 
-# Bind custom keybindings
-$env.config = (
-  $env.config
-  | upsert keybindings (
-      $env.config.keybindings
-      | append [
-          {
-              name: tv_completion,
-              modifier: Control,
-              keycode: char_t,
-              mode: [vi_normal, vi_insert, emacs],
-              event: {
-                  send: executehostcommand,
-                  cmd: "tv_smart_autocomplete"
-              }
-          }
-          {
-              name: tv_history,
-              modifier: Control,
-              keycode: char_r,
-              mode: [vi_normal, vi_insert, emacs],
-              event: {
-                  send: executehostcommand,
-                  cmd: "tv_shell_history"
-              }
-          }
-      ]
-  )
-)
diff --git a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/zsh/site-functions/_tv b/./results/television-x86_64-linux/share/zsh/site-functions/_tv
index 2011a0d..73278ed 100644
--- a/nix/store/106h7vraipjn2c44lkr68kkd1xaljc9z-television-0.13.12/share/zsh/site-functions/_tv
+++ b/./results/television-x86_64-linux/share/zsh/site-functions/_tv
@@ -109,9 +109,3 @@ _tv_shell_history() {
 }
 
 
-zle -N tv-smart-autocomplete _tv_smart_autocomplete
-zle -N tv-shell-history _tv_shell_history
-
-
-bindkey '{tv_smart_autocomplete_keybinding}' tv-smart-autocomplete
-bindkey '{tv_shell_history_keybinding}' tv-shell-history
```

Looks good
