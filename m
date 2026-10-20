From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: run tests without the network-access disable patch
Date: Tue, 20 Oct 2026 13:45:09 +0000
Message-ID: <573523.rc4325675466@nixpkgs.nixlore.dev>
In-Reply-To: <573523.rc4261254917@nixpkgs.nixlore.dev>
References: <573523@nixpkgs.nixlore.dev> <573523.rc4261254917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573523#discussion_r4325675466
X-GitHub-Login: panicgh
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

@jfroche:
I opened https://github.com/open-telemetry/opentelemetry-cpp/pull/4718 but they require to sign a CLA. Since you came up with the change, I think you should be author of the commit etc, but I don't know how to do this on your behalf. I won't sign a CLA claiming it is mine when changes are your's. Please consider upstreaming your improvements.
