From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Mon, 27 Jul 2026 17:38:44 +0000
Message-ID: <545270.rc3659551294@nixpkgs.nixlore.dev>
In-Reply-To: <545270.rc3657586811@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev> <545270.rc3657586811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#discussion_r3659551294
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

I am sympathetic to raising awareness around `pkgsStatic` but this feels like the wrong layer. Right now I see this line as pollution (since it's easily automatable) that will need to be removed once we get something more systemic.

having a `--static` flag in nixpkgs-review to automatically test static builds or a suggestion in the PR template (`(optional) have you tried building pkgsStatic.<PKG> ?` but it's already too long) would feel more appropriate (to me).

It's not a great suggestion sry but if you care about this maybe you could add yourself to the maintainers list  to get notified when it gets updated ?
