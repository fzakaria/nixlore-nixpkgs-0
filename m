From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.9.0
Date: Mon, 09 Nov 2026 17:08:04 +0000
Message-ID: <583471.rc4515585362@nixpkgs.nixlore.dev>
In-Reply-To: <583471.patch.7b315b85d620@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev> <583471.patch.7b315b85d620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471#discussion_r4515585362
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -91,60 +90,83 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ ps ];
> +
> +  # Flow tests exchange QUIC packets over loopback.
> +  __darwinAllowLocalNetworking = true;
> +
> +  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Needs a live powerd connection, unavailable in the sandbox.
> +    "--skip=activity_macos::tests::the_spi_reports_a_running_cpu_and_accepts_a_subscription"

```suggestion
    "--skip=activity_macos::tests::the_spi_reports_a_running_cpu_and_accepts_a_subscription"
    
    # Darwin's sandbox localhost rule does not cover IPv4-mapped IPv6
    # traffic used by this dual-stack test.
    "--skip=an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers"
];
```
