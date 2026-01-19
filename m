From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 19 Jan 2026 08:05:23 +0000
Message-ID: <478109.rc2703666518@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2701262271@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2701262271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2703666518
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/test-containers-bittorrent.nix b/nixos/tests/test-containers-bittorrent.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +  testScript =
> +    { containers, ... }:
> +    ''
> +      start_all()
> +
> +      # Wait for network and miniupnpd.
> +      router.systemctl("start network-online.target")

I think this is no longer the case since https://github.com/NixOS/nixpkgs/commit/62f30634db2146c23f9aff1c9b598524652bbeb7
