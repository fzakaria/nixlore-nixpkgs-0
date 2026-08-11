From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 10:49:27 +0000
Message-ID: <511659.rc3757270662@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3757270662
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,158 @@
> [...]
> +              description = "The address to bind to.";
> +            };
> +
> +            port = lib.mkOption {
> +              type = lib.types.port;
> +              default = 6666;
> +              description = "Accept connections on the specified port.";
> +            };

Instead of forcing use of IP binds, maybe we could also support unix socket binding?

https://github.com/apache/kvrocks/blob/3c1ac18172777cef83bbd6d287c1d28fd4231fba/kvrocks.conf#L14-L21

Maybe the easiest solution would be to set [`socket-fd = 3`](https://github.com/apache/kvrocks/blob/3c1ac18172777cef83bbd6d287c1d28fd4231fba/kvrocks.conf#L23-L31) and then let users set `listenStreams` for a systemd socket? That way you'll be able to let the user set their mechanism of choice with a single option.
