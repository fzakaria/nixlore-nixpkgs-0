From: "stevalkr" <stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf: don't source automatically
Date: Mon, 01 Sep 2025 02:26:15 +0000
Message-ID: <433661.c3240685577@nixpkgs.nixlore.dev>
In-Reply-To: <433661@nixpkgs.nixlore.dev>
References: <433661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433661#issuecomment-3240685577
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original command in `nixos/modules/programs/fzf.nix` was not broken, but it was incorrect. The `key-bindings.fish` script still exists in the `fzf` package https://github.com/NixOS/nixpkgs/blob/b9efb0dc3a559b861fc7b232990b0ee3bcc6ac35/pkgs/by-name/fz/fzf/package.nix#L66-L67, but there are a few inconsistencies in how it's handled compared to the `bash` and `zsh` scripts:

- File differences: `bash` and `zsh` have both `completion.*sh` and `key-bindings.*sh` files. `fish` only has `key-bindings.fish`. The completion is handled by `fish` itself.

- Behavioral differences: The `bash` and `zsh` scripts are sourced to apply the bindings directly. The `fish` script, only defines a function (fzf_key_bindings) and does not execute it.

The new `fzf --<shell>` commands combine completion and key-bindings, whereas the NixOS module separates these options. Two paths forward are possible:

- Align with `fzf`: We could adopt `fzf`'s combined approach by replacing `cfg.fuzzyCompletion` and `cfg.keybindings` with `cfg.enable<shell>Integration` options, similar to the Home Manager module.

- Maintain separation (current fix): To keep the options separate for `bash` and `zsh`, the current fix makes the fish integration more consistent by executing the `fzf_key_bindings` function immediately after sourcing. Since there is no `completion.fish`, this approach is equivalent to running `fzf --fish | source` but "looks more consistent" to `bash` and `zsh`.

Reference to the Home Manager module:
https://github.com/nix-community/home-manager/blob/07fc025fe10487dd80f2ec694f1cd790e752d0e8/modules/programs/fzf.nix#L22-L62
