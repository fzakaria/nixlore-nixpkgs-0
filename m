From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.jj-nvim: reduce install size
Date: Sat, 14 Feb 2026 19:41:40 +0000
Message-ID: <490364.rc2807842883@nixpkgs.nixlore.dev>
In-Reply-To: <490364.patch.870b84a6365b@nixpkgs.nixlore.dev>
References: <490364@nixpkgs.nixlore.dev> <490364.patch.870b84a6365b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490364#discussion_r2807842883
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1617,6 +1617,14 @@ assertNoAdditions {
>      dependencies = [ self.lush-nvim ];
>    };
>  
> +  jj-nvim = super.jj-nvim.overrideAttrs {
> +    # Don't install 30 MB of GIFs
> +    installPhase = ''
> +      mkdir $out
> +      cp -r lua $out

issue: We should install all directories and exclude the problematic directory. This can be done by removing the problematic directory in a `prePatch` hook.

Reason: In the future, the plugin author could add other directories (like `plugin/`) that need to be installed. 
With this PR, we would miss out on such changes.
