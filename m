From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:54:08 +0000
Message-ID: <564752.rc4175263655@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175263655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
> @@ -108,6 +119,35 @@
> [...]
> +        trusted_line = next(
> +          (line for line in ruleset.splitlines() if "trusted interfaces" in line), None
> +        )
> +        assert trusted_line is not None, "expected a trusted interfaces rule in the nftables ruleset"
> +        assert "nordlynx" in trusted_line, f"expected nordlynx to be a trusted interface, got: {trusted_line}"
> +
> +      def verify_norduserd_socket(self):
> +        # norduserd listens on /tmp/<uid>-norduserd.sock

```suggestion
```
