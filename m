From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: 3.8.1 -> 3.9.0; python3Packages.botan3: init at 3.9.0
Date: Wed, 06 Aug 2025 20:09:04 +0000
Message-ID: <431175.rc2258174233@nixpkgs.nixlore.dev>
In-Reply-To: <431175.rc2254714247@nixpkgs.nixlore.dev>
References: <431175@nixpkgs.nixlore.dev> <431175.rc2254714247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431175#discussion_r2258174233
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botan3/default.nix b/pkgs/development/python-modules/botan3/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # remove again, when https://github.com/randombit/botan/pull/5040 got
> +    # merged
> +    cp ${./pyproject.toml} pyproject.toml
> +  ''
> +  + (
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        botanLibPath=$(find ${botan3.out}/lib -name 'libbotan-3.dylib' | head -n1)

I added the `buildInputs` and `nativeBuildInputs` again.
