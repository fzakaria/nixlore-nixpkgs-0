From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovim-require-check-hook: make sure plugin scripts are sourced
Date: Tue, 02 Jun 2026 20:52:04 +0000
Message-ID: <527228.rc3344344313@nixpkgs.nixlore.dev>
In-Reply-To: <527228.rc3344283805@nixpkgs.nixlore.dev>
References: <527228@nixpkgs.nixlore.dev> <527228.rc3344283805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527228#discussion_r3344344313
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -664,6 +665,14 @@ assertNoAdditions {
>      checkInputs = [ self.nvim-cmp ];
>    };
>  
> +  cmp-buffer = super.cmp-buffer.overrideAttrs {
> +    checkInputs = [ self.nvim-cmp ];

IIRC, nvim-cmp is a special case where we don't want to add it as a dependency to cmp sources, because blink-cmp has a compatibility layer and can use the sources, too.
