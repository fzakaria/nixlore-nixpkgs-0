From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: license: a lot of vimPlugins have wrong license
Date: Sun, 17 May 2026 14:43:29 +0000
Message-ID: <521202.c4471028620@nixpkgs.nixlore.dev>
In-Reply-To: <521202@nixpkgs.nixlore.dev>
References: <521202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521202#issuecomment-4471028620
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, the updater script delegates the determination of the license for GitHub repos to the GitHub API. If GitHub is able to pick up the right license, that is reflected in the license that is automatically generated. When GitHub is not able to determine the license, `unfree` is chosen as the default.

For example, compare:

- https://api.github.com/repos/chrisbra/CheckAttach/license  (GitHub does not infer the license)
- https://api.github.com/repos/nanotee/zoxide.vim/license  (GitHub infers MIT)

To set a different license, one can override the values from `generated.nix` using `overrides.nix`. See this explanation in the manual: https://nixos.org/manual/nixpkgs/unstable/#neovim-plugin-license-overrides

For example, the license for `CheckAttach` is set here, which is also what you see on [search.nixos.org](https://search.nixos.org/packages?channel=unstable&query=CheckAttach#show=vimPlugins.CheckAttach): https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/pkgs/applications/editors/vim/plugins/overrides.nix#L515-L519
