From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:53:53 +0000
Message-ID: <564752.rc4175262798@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175262798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
> @@ -108,6 +119,35 @@
> [...]
> +        # fileshare is only spawned by norduserd once meshnet is enabled,
> +        # which requires a logged in account. Instead, run nordfileshare directly.
> +        self.machine.execute(f"sudo -u {self.user} nordfileshare")
> +        self.__verify_socket_group("/tmp/fileshare.sock")
> +
> +      def __verify_socket_group(self, path):
> +        # the nordvpn group is always named "nordvpn" or "kanye" in these
> +        # test nodes -- see the group= overrides in the node definitions above

```suggestion
```
