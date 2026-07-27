From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Mon, 27 Jul 2026 14:50:26 +0000
Message-ID: <545270.rc3658281717@nixpkgs.nixlore.dev>
In-Reply-To: <545270.rc3657586811@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev> <545270.rc3657586811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#discussion_r3658281717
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

It is [Tier 4](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-4-1) architecture, which means that breakages block nothing.

A lot of things don't build statically, and never did.I find it useful to leave a test that at some point package was fixed to build statically, so other contributors at least aware that they are about to break the build, albeit they are not obliged to maintain it.
