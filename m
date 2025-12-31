From: "YuanYuYuan" <YuanYuYuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: separate completion and integration cleanly, for real
Date: Wed, 31 Dec 2025 08:04:48 +0000
Message-ID: <474955.rc2654980696@nixpkgs.nixlore.dev>
In-Reply-To: <474955.patch.82f750dc41a1@nixpkgs.nixlore.dev>
References: <474955@nixpkgs.nixlore.dev> <474955.patch.82f750dc41a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474955#discussion_r2654980696
X-GitHub-Login: YuanYuYuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -43,16 +43,26 @@ let
> [...]
> +          }
> +        ' television/utils/shell/completion.$shell completion.$shell
> +
> +        installShellCompletion --cmd tv completion_pure.$shell
> +      done
> +
> +      # nushell doesn't contain regular completion for now
> +      "$out/bin/tv" init nu > $out/share/television/completion.nu

I believe we need to remove the bindings from the completion.nu. I observed that the keybinding has been hijacked with this patch.

```bash
✦  ➜ cat ~/.nix-profile/share/television/completion.nu
def tv_smart_autocomplete [] {
    let line = (commandline)
    let cursor = (commandline get-cursor)
    let lhs = ($line | str substring 0..$cursor)
    let rhs = ($line | str substring $cursor..)
    let output = (tv --no-status-bar --inline --autocomplete-prompt $lhs | str trim)

    if ($output | str length) > 0 {
        let needs_space = not ($lhs | str ends-with " ")
        let lhs_with_space = if $needs_space { $"($lhs) " } else { $lhs }
        let new_line = $lhs_with_space + $output + $rhs
        let new_cursor = ($lhs_with_space + $output | str length)
        commandline edit --replace $new_line
        commandline set-cursor $new_cursor
    }
}

def tv_shell_history [] {
    let current_prompt = (commandline)
    let cursor = (commandline get-cursor)
    let current_prompt = ($current_prompt | str substring 0..$cursor)

    let output = (tv nu-history --no-status-bar --inline --input $current_prompt | str trim)

    if ($output | is-not-empty) {
        commandline edit --replace $output
        commandline set-cursor --end
    }
}

# Bind custom keybindings
$env.config = (
  $env.config
  | upsert keybindings (
      $env.config.keybindings
      | append [
          {
              name: tv_completion,
              modifier: Control,
              keycode: char_t,
              mode: [vi_normal, vi_insert, emacs],
              event: {
                  send: executehostcommand,
                  cmd: "tv_smart_autocomplete"
              }
          }
          {
              name: tv_history,
              modifier: Control,
              keycode: char_r,
              mode: [vi_normal, vi_insert, emacs],
              event: {
                  send: executehostcommand,
                  cmd: "tv_shell_history"
              }
          }
      ]
  )
)
```

This is how I use television with home-manger.


```nix
# flake.nix
  inputs = {
    nixpkgs-patched = {
      url = "github:Aleksanaa/nixpkgs";
    };
  }
  
# home.nix
  programs = {
    television = {
      enable = true;
      package = pkgsPatched.television;
    };
  }
```
