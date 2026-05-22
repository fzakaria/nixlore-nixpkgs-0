From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Fri, 22 May 2026 17:31:14 +0000
Message-ID: <520696.rc3290205089@nixpkgs.nixlore.dev>
In-Reply-To: <520696.patch.281cf61b41b3@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev> <520696.patch.281cf61b41b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#discussion_r3290205089
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
> @@ -15,38 +15,42 @@
> [...]
>      smp
>    ];
>  
> +  optional-dependencies = {
> +    serial = [ pyserial ];
> +    ble = [ bleak ];
> +    udp = [ ];
> +  };

```suggestion
    all = lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
  };
```
