From: "marcalff" <marcalff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: run tests without the network-access disable patch
Date: Tue, 20 Oct 2026 18:38:51 +0000
Message-ID: <573523.rc4328799336@nixpkgs.nixlore.dev>
In-Reply-To: <573523.rc4261254917@nixpkgs.nixlore.dev>
References: <573523@nixpkgs.nixlore.dev> <573523.rc4261254917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573523#discussion_r4328799336
X-GitHub-Login: marcalff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -49,6 +48,23 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optional stdenv.hostPlatform.isDarwin ./0002-Disable-segfaulting-test-on-Darwin.patch;
>  
> +  # gtest_add_tests registers every gtest case as its own ctest test, and a few
> +  # test binaries bind a hardcoded port, so running those cases concurrently makes them fight over the port.
> +  # Use a ctest resource lock per port to serialise only the affected binaries
> +  postPatch = ''

@pbsds @panicgh 

Thanks for contributing the fix upstream.

We welcome issues/pr at opentelemetry-cpp, it benefits everyone:

* less local patches to maintain downstream for you
* more stability for everyone using opentelemetry-cpp (ourselves, and sibling streams)

-- Marc
Maintainer of opentelemetry-cpp.
