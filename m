From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Mon, 27 Jul 2026 20:57:11 +0000
Message-ID: <545270.rc3660848611@nixpkgs.nixlore.dev>
In-Reply-To: <545270.rc3657586811@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev> <545270.rc3657586811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#discussion_r3660848611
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

thanks for linking those reviewers comments. None are very convincing though. I would even add that testing the static version when running the tests for the dynamically linked version is misleading.
tests 
In my experience, passthru.tests is more used to test the runtime behavior rather than checking if a build succeeds, which https://nixos.org/manual/nixpkgs/stable/#var-passthru-tests doesn't mention explicitly but the examples do.

> Can we stick to RFC, nixpkgs manual and other written rules, please?

Not sure what you mean, it's precisely because to me this doesn't follow any written rule (or rather goes against it) that I mention my concerns.
