From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcron: 1.2.1 -> 1.2.3
Date: Sun, 09 Aug 2026 15:44:29 +0000
Message-ID: <543593.rc3744329082@nixpkgs.nixlore.dev>
In-Reply-To: <543593.patch.c0295f7d231c@nixpkgs.nixlore.dev>
References: <543593@nixpkgs.nixlore.dev> <543593.patch.c0295f7d231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543593#discussion_r3744329082
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcron/package.nix b/pkgs/by-name/mc/mcron/package.nix
> @@ -8,16 +8,23 @@
> [...]
> -    sha256 = "0bkn235g2ia4f7ispr9d55c7bc18282r3qd8ldhh5q2kiin75zi0";
> +    sha256 = "sha256-G8jA02LTsaMPoAcdf6tpa7/B2h7VNsQuBIC7n/0iFU4=";
>    };
>  
> -  # don't attempt to chmod +s files in the nix store
> +  patches = [
> +    ./mac-username.patch
> +  ];

Should this be

```suggestion
  patches = lib.optionals stdenv.hostPlatform.isDarwin [
    ./mac-username.patch
  ];
```
?
