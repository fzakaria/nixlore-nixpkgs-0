From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: enable treesitter tests
Date: Thu, 16 Apr 2026 15:42:02 +0000
Message-ID: <509368.c4261386275@nixpkgs.nixlore.dev>
In-Reply-To: <509368@nixpkgs.nixlore.dev>
References: <509368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509368#issuecomment-4261386275
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately enabing `doCheck = true` would also bring in other Lua packages intended for full `functionaltest` but seems not required for `functionaltest__treesitter`:

https://github.com/NixOS/nixpkgs/blob/fbc6a6cc99fdc462a2fbe2da5f6806047fb3073b/pkgs/by-name/ne/neovim-unwrapped/package.nix#L76-L83

which would bring more pacakges than intended to `neovim-unwrapped`'s closure, most importantly CMake:

```
/nix/store/0k0l4wp0b96zi5krv3lkin4hi3z4656r-neovim-unwrapped-0.12.1
└───/nix/store/2aqp0frz9zl11998wb0q3bicfk3qiqjv-luajit-2.1.1741730670-env
    └───/nix/store/2ck7nv7224kln8cxp4pfh8hb7sbsvir5-luajit2.1-busted-2.3.0-1
        └───/nix/store/8pidrszjv4xv53y8ix7l2rls94vvihxa-luarocks_bootstrap-3.13.0
            └───/nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2
```
