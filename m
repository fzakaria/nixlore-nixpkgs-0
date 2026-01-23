From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: reintroduce mobile assets
Date: Fri, 23 Jan 2026 13:09:39 +0000
Message-ID: <483023.rc2721134346@nixpkgs.nixlore.dev>
In-Reply-To: <483023.patch.b80b16d3bbb9@nixpkgs.nixlore.dev>
References: <483023@nixpkgs.nixlore.dev> <483023.patch.b80b16d3bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483023#discussion_r2721134346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -131,8 +131,92 @@ let
> [...]
>      hash = "sha256-RSoCRcUGnavcNdZEfmBdtxJbEXhiOvbA8IwSeGBkWcs=";
>    };
> +  # mini implementation of https://github.com/kentcdodds/cross-env
> +  # because that was not trivial to package and we don't need most
> +  # of its functionality anyway
> +  cross-env = writeScriptBin "cross-env" ''
> +    #!${python3}/bin/python3
> +

```suggestion
  cross-env = pkgs.writers.writePython3Bin "cross-env" { } ''
```
