From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylance: 1.0.2 -> 1.0.3
Date: Thu, 22 Jan 2026 23:56:39 +0000
Message-ID: <482481.rc2719084484@nixpkgs.nixlore.dev>
In-Reply-To: <482481.patch.8d649cc301a2@nixpkgs.nixlore.dev>
References: <482481@nixpkgs.nixlore.dev> <482481.patch.8d649cc301a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482481#discussion_r2719084484
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
> @@ -148,6 +155,26 @@ buildPythonPackage (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      # Build hangs after all the tests are run due to a torch subprocess not exiting
>      "test_multiprocess_loading"
> +
> +    # torch._inductor.exc.InductorError: CppCompileError: C++ compile error
> +    # OpenMP support not found
> +    # TODO: figure out why this only happens on python 3.13 and not 3.14

so it's failing on 3.13 and works of 3.14 ? not the other way around ?
