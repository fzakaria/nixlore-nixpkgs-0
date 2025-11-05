From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 06:32:33 +0000
Message-ID: <458083.rc2493196689@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2493196689
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
>    };
>  
> +  patches = [
> +    ./fix-lv2-include.patch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    ./fix-audiounit-makefile.patch
> +  ];

Could you give a little bit more context on these patches? Is it applicable to contribute them upstream, and if not, why? I'm pretty sure the Makefile patch _can_ be contributed. If that's the case, could you use `fetchpatch`? Put a comment for it too in that case. Also, it's a good practice to not condition patches upon `hostPlatform`, so that no matter what system you are using, and you are updating the package, you will be at least aware of patches that don't apply anymore.
