From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Tue, 28 Jul 2026 10:26:34 +0000
Message-ID: <545270.rc3664739037@nixpkgs.nixlore.dev>
In-Reply-To: <545270.rc3657586811@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev> <545270.rc3657586811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#discussion_r3664739037
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/luv/lib.nix b/pkgs/development/lua-modules/luv/lib.nix
> @@ -30,13 +32,11 @@ stdenv.mkDerivation {
> [...]
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
> +  nativeBuildInputs = [ cmake ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
>  
>    passthru.tests = {
>      # Test luv too
>      luv = lua.pkgs.luv.passthru.tests.test;
> +    static = pkgsStatic.lua.pkgs.libluv;

> If this is preferred, I can write patches so tier-1 platforms are no-rebuild. Sometimes less pretty code, but no staging.

Bottleneck is maintainers so more readable ("prettier") code takes priority over rebuilds.

Thanks for taking into account my feedback. pkgsStatic fixes are of course welcome.
