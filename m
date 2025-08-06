From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-notify: skip fzf check on darwin
Date: Wed, 06 Aug 2025 07:32:47 +0000
Message-ID: <431337.rc2256160318@nixpkgs.nixlore.dev>
In-Reply-To: <431337.patch.76e60603203c@nixpkgs.nixlore.dev>
References: <431337@nixpkgs.nixlore.dev> <431337.patch.76e60603203c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431337#discussion_r2256160318
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2601,6 +2601,11 @@ in
>      checkInputs = [
>        self.fzf-lua
>      ];
> +
> +    nvimSkipModules = lib.optionals stdenv.hostPlatform.isDarwin [
> +      # FIXME: Fzf-lua address in use error we disabled in `luaPackages` check is also here

Is it me or this comment does not make sense?
