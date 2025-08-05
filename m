From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: 3.8.1 -> 3.9.0; python3Packages.botan3: init at 3.9.0
Date: Tue, 05 Aug 2025 16:30:42 +0000
Message-ID: <431175.rc2254797489@nixpkgs.nixlore.dev>
In-Reply-To: <431175.patch.3236cf2c58ea@nixpkgs.nixlore.dev>
References: <431175@nixpkgs.nixlore.dev> <431175.patch.3236cf2c58ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431175#discussion_r2254797489
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botan3/default.nix b/pkgs/development/python-modules/botan3/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    # remove again, when https://github.com/randombit/botan/pull/5040 got
> +    # merged
> +    cp ${./pyproject.toml} pyproject.toml
> +  ''
> +  + (
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        botanLibPath=$(${findutils}/bin/find ${lib.getLib botan3}/lib -name 'libbotan-3.dylib' -print -quit)

A bit overengineered
```suggestion
        botanLibPath=$(find ${lib.getLib botan3}/lib -name 'libbotan-3.dylib' -print -quit)
```
Findutils are already a part of Stdenv
