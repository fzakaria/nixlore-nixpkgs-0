From: "nicksloan" <nicksloan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Thu, 30 Apr 2026 12:11:27 +0000
Message-ID: <513019.c4352330136@nixpkgs.nixlore.dev>
In-Reply-To: <513019@nixpkgs.nixlore.dev>
References: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019#issuecomment-4352330136
X-GitHub-Login: nicksloan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now that this commit has arrived in nixpkgs-unstable, I've tried again and I get stuck on the same hang.

To be thorough, I'm running `nix profile upgrade dotfiles`, and my flake.nix looks like this:

```nix
{
  description = "Nick's personal environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { nixpkgs, ... }:
    let
      system = "aarch64-darwin";
      pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
    in
    {
      packages.${system}.default = pkgs.buildEnv {
        name = "nick-env";
        paths = with pkgs; [
          awscli2
          binaryen
          claude-code
          direnv
          docker
          fd
          fzf
          gh
          git
          ncurses
          neovim
          ngrok
          nodejs_24
          ripgrep
          stripe-cli
          tailscale
          tmux
          tree-sitter
          typescript-language-server
          viu
          vscode-langservers-extracted
        ];
      };
    };
}
```

If there is some local cache that needs to be told to check nixpkgs for updates, I'm not sure how to find that. I'm also not sure how to confirm that I'm trying to build against a later commit than the one mentioned.
