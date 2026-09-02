From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 19:58:00 +0000
Message-ID: <559197.rc3918097867@nixpkgs.nixlore.dev>
In-Reply-To: <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev> <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#discussion_r3918097867
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3161,6 +3167,26 @@ assertNoAdditions {
>      };
>    });
>  
> +  notmuch-nvim = super.notmuch-nvim.overrideAttrs {
> +    propagatedBuildInputs = [
> +      notmuch
> +    ];

Can you document why this needs `propagatedBuildInputs` and can't go to `runtimeDeps`?

Also, users will probably encounter `notmuch command not found` error when running this plugin without installing notmuch system-wide, because `propagatedBuildInputs` does not add notmuch to `$PATH` like `runtimeDeps` does.
