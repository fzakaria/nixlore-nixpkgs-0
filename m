From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre: drop
Date: Mon, 03 Aug 2026 19:56:01 +0000
Message-ID: <548558.rc3707245222@nixpkgs.nixlore.dev>
In-Reply-To: <548558.patch.4b1dc6b9ba76@nixpkgs.nixlore.dev>
References: <548558@nixpkgs.nixlore.dev> <548558.patch.4b1dc6b9ba76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548558#discussion_r3707245222
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -427,14 +427,9 @@ in
> [...]
> -      {
> -        name = "PCRE";
> -        dep = pcre;
> -      }
> -    ];
> -  };
> +  lrexlib-pcre = lib.optionalAttrs config.allowAliases {
> +    lrexlib-pcre = throw "lrexlib-pcre was removed as PCRE library is End-Of-Live";

quibble:


```suggestion
    lrexlib-pcre = throw "lrexlib-pcre was removed as the PCRE library is end-of-life";
```
