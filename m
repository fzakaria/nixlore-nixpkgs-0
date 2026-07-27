From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Mon, 27 Jul 2026 17:56:00 +0000
Message-ID: <545270.rc3659667504@nixpkgs.nixlore.dev>
In-Reply-To: <545270.rc3657586811@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev> <545270.rc3657586811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#discussion_r3659667504
X-GitHub-Login: KAction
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

Some other reviewers feel different:

https://github.com/NixOS/nixpkgs/pull/543003#issuecomment-5016773740
https://github.com/NixOS/nixpkgs/pull/544832#pullrequestreview-4763886818

I care about pkgsStatic, but I don't have bandwidth to be notified about every issue in every package for which I `s/-shared/-static/`in its Makefile. If there was a thing like `++ lib.optionals stdenv.hostPlatform.isStatic [ kaction ]`, that would be great. But I don't think it is possible. What I can offer is that I leave a comment with my handle above `static = ` line.

Can we stick to RFC, nixpkgs manual and other written rules, please?
