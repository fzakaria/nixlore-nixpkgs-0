From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: 3.4.0 -> 3.5.1
Date: Tue, 01 Dec 2026 21:56:53 +0000
Message-ID: <591380.rc4761578757@nixpkgs.nixlore.dev>
In-Reply-To: <591380.rc4758274945@nixpkgs.nixlore.dev>
References: <591380@nixpkgs.nixlore.dev> <591380.rc4758274945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591380#discussion_r4761578757
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
> @@ -48,8 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    mesonFlags = [
> -    "-Dbuild_tests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
> -    "-Dbuild_examples=true"
> +    (lib.mesonBool "build_examples" true)

Not necessarily *needed* but they do allow testing that everything works fine.
