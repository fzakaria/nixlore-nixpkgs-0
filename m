From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.filemention-nvim: init at 0-unstable-2026-05-21
Date: Tue, 26 May 2026 16:37:10 +0000
Message-ID: <524494.rc3305360980@nixpkgs.nixlore.dev>
In-Reply-To: <524494.rc3305343309@nixpkgs.nixlore.dev>
References: <524494@nixpkgs.nixlore.dev> <524494.rc3305343309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524494#discussion_r3305360980
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1478,6 +1434,10 @@ assertNoAdditions {
>      };
>    });
>  
> +  filemention-nvim = super.filemention-nvim.overrideAttrs {
> +    checkInputs = self.fff-nvim;
> +  };
> +

`checkInputs` are for `optional` dependencies that cause the package to fail building because of us walking the lua modules and testing requiring them. If the build passes without it, just remove it.
