From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 18:28:08 +0000
Message-ID: <547493.rc3692546045@nixpkgs.nixlore.dev>
In-Reply-To: <547493.r4831154625@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.r4831154625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3692546045
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2021,6 +2022,14 @@ assertNoAdditions {
>      ];
>    };
>  
> +  kenjutu = super.kenjutu.overrideAttrs {
> +    dependencies = [ kenjutu-kjn ];

suggestion: make sure the nvim plugin uses the same source.
We might want to move this to non-generated. @GaetanLepage wdyt?

```suggestion
    src = kenjutu-kjn.src;
    dependencies = [ kenjutu-kjn ];
```
