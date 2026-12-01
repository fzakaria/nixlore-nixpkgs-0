From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Tue, 01 Dec 2026 18:28:18 +0000
Message-ID: <546003.rc4758942015@nixpkgs.nixlore.dev>
In-Reply-To: <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r4758942015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tailscale-serve.nix b/nixos/tests/tailscale-serve.nix
> @@ -0,0 +1,76 @@
> [...]
> +    timeout = timedelta(minutes=1)
> +
> +    with subtest("Serve waits for readiness at boot"):
> +        machine.wait_until_succeeds(
> +            "test -e /run/tailscale-wait-started || test -e /run/tailscale-serve-called",
> +            timeout=timeout,
> +        )
> +        machine.succeed("test ! -e /run/tailscale-serve-called")

First we allow tailscale-serve-called, but then it is an error?
