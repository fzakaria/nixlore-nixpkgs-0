From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mcphub-nvim: init at 6.2.0-unstable-2026-01-18
Date: Mon, 09 Feb 2026 22:10:32 +0000
Message-ID: <488779.rc2784770801@nixpkgs.nixlore.dev>
In-Reply-To: <488779.patch.b67025a4ad6a@nixpkgs.nixlore.dev>
References: <488779@nixpkgs.nixlore.dev> <488779.patch.b67025a4ad6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488779#discussion_r2784770801
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2017,6 +2017,19 @@ assertNoAdditions {
> [...]
> +    checkInputs = [
> +      # Required by mcphub.extensions.luali
> +      self.lualine-nvim
> +    ];
> +
> +    nvimSkipModules = [
> +      # ENOENT: no such file or directory (cmd): 'npm'
> +      "bundled_build"

https://github.com/ravitemer/mcphub.nvim/blob/main/flake.nix lists more modules to skip but if it builds it's probably ok ?
