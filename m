From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 08:59:53 +0000
Message-ID: <478109.rc2735553503@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720759260@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720759260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2735553503
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1421,3 +1409,174 @@ def switch_root(self) -> None:
> [...]
> +            addr_info.get("local")
> +            for iface in ip_output_data
> +            if iface.get("ifname") != "lo"
> +            for addr_info in iface.get("addr_info", [])
> +            if addr_info.get("family") == "inet"
> +        ]
> +
> +        return "\n".join(f"ssh -o User=root {addr}" for addr in ip_addresses)

This works and is much, much nicer. Implemented.
