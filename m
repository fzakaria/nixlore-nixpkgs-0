From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: use evalModule to typecheck plugins config
Date: Mon, 09 Mar 2026 16:17:16 +0000
Message-ID: <488793.rc2906484059@nixpkgs.nixlore.dev>
In-Reply-To: <488793.rc2890872680@nixpkgs.nixlore.dev>
References: <488793@nixpkgs.nixlore.dev> <488793.rc2890872680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488793#discussion_r2906484059
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
> @@ -0,0 +1,115 @@
> [...]
> +          default = null;
> +        };
> +
> +        optional = mkEnableOption "optional" // {
> +          description = "Don't load by default (load with :packadd)";
> +        };
> +
> +        plugin = mkOption {

actually it is also a breaking change for all users using `wrapNeovimUnstable` since the naming predates `makeVimPackageInfo` so I would rather not do it, at least for now. Maybe we can later leverage the module renaming utilities though I think it doesn't work with submodules.
