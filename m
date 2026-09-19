From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: move to by-name
Date: Sat, 19 Sep 2026 14:19:46 +0000
Message-ID: <564916.rc4053426199@nixpkgs.nixlore.dev>
In-Reply-To: <564916.patch.856f5784f77d@nixpkgs.nixlore.dev>
References: <564916@nixpkgs.nixlore.dev> <564916.patch.856f5784f77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564916#discussion_r4053426199
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroid/package.nix b/pkgs/by-name/as/astroid/package.nix
> @@ -13,21 +13,26 @@
> [...]
>    gsettings-desktop-schemas,
>    gobject-introspection,
>    python3,
>    fetchpatch,
>  
> -  # vim to be used, should support the GUI mode.
> -  vim,
> +  vim-full,

Not particularly wedded to this, but what do you think about this override interface?

```suggestion
  vim-full,
  vimWithGuiSupport ? vim-full.override { features = "normal"; },
```
