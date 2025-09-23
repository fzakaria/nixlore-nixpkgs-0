From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shh: 2025.7.13 -> 2025.9.22
Date: Tue, 23 Sep 2025 08:32:00 +0000
Message-ID: <445216.rc2371572174@nixpkgs.nixlore.dev>
In-Reply-To: <445216@nixpkgs.nixlore.dev>
References: <445216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445216#discussion_r2371572174
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/vm-test.nix b/pkgs/by-name/sh/shh/vm-test.nix
> @@ -0,0 +1,24 @@
> [...]
> +    start_all()
> +    machine.wait_for_unit("multi-user.target")
> +
> +    result = machine.succeed("shh run --mode aggressive --filesystem-whitelisting --network-firewalling -- hello")
> +
> +    assert "Hello, world!" in result
> +    assert "Start of suggested service options" in result
> +    assert "ProtectSystem=strict" in result

Feels a little risky to have such a specific assertion in a test. Shouldn't we just test the basic execution of the app, _not_ what kinds of configuration it recommends?
