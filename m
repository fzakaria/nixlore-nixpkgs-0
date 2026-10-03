From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:54:04 +0000
Message-ID: <564752.rc4175263335@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175263335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
> @@ -108,6 +119,35 @@
> [...]
> +      def verify_norduserd_socket(self):
> +        # norduserd listens on /tmp/<uid>-norduserd.sock
> +        uid = self.machine.succeed(f"id -u {self.user}").strip()
> +        self.__verify_socket_group(f"/tmp/{uid}-norduserd.sock")
> +
> +      def verify_fileshare_socket(self):
> +        # fileshare is only spawned by norduserd once meshnet is enabled,
> +        # which requires a logged in account. Instead, run nordfileshare directly.

```suggestion
```
