From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-networkd-vrf: fix race when checking routing tables
Date: Mon, 31 Aug 2026 21:38:27 +0000
Message-ID: <558121.rc3898609221@nixpkgs.nixlore.dev>
In-Reply-To: <558121.patch.79d02968222b@nixpkgs.nixlore.dev>
References: <558121@nixpkgs.nixlore.dev> <558121.patch.79d02968222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558121#discussion_r3898609221
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-vrf.nix b/nixos/tests/systemd-networkd-vrf.nix
> @@ -146,6 +146,14 @@ in
> [...]
> +        # network.target does not wait for networkd to finish configuring
> +        # the links, so the routes may not be installed yet.
> +        def configured(dev):
> +            status = json.loads(client.succeed(f"networkctl status --json=short {dev}"))
> +            return status["AdministrativeState"] == "configured"
> +
> +        for dev in ["vrf1", "vrf2", "eth1", "eth2"]:
> +            retry(lambda _, dev=dev: configured(dev))

I have no idea what that means. But this much simple thing works just as well:

```suggestion
            retry(lambda _: configured(dev))
```
