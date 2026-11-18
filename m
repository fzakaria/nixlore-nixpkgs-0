From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.lua-resty-http: add lua-resty-string to fix runtime
Date: Wed, 18 Nov 2026 18:16:43 +0000
Message-ID: <589353.rc4618746842@nixpkgs.nixlore.dev>
In-Reply-To: <589353.patch.b76a6119097b@nixpkgs.nixlore.dev>
References: <589353@nixpkgs.nixlore.dev> <589353.patch.b76a6119097b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589353#discussion_r4618746842
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -545,6 +545,13 @@ in
> [...]
>    };
>  
> +  lua-resty-http = prev.lua-resty-http.overrideAttrs (old: {
> +    # https://github.com/ledgetech/lua-resty-http/issues/352
> +    propagatedBuildInputs = old.propagatedBuildInputs ++ [
> +      final.lua-resty-string
> +    ];
> +  });

suggestion: this should do the trick (I haven't tested it myself).

```suggestion
  lua-resty-http = prev.luaLib.overrideLuarocks prev.lua-resty-http (old: {
    # https://github.com/ledgetech/lua-resty-http/issues/352
    propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [
      final.lua-resty-string
    ];
  });
```
