From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: test: Build out a private Tor network to make test end-to-end
Date: Sat, 14 Mar 2026 20:54:54 +0000
Message-ID: <498207.rc2935815913@nixpkgs.nixlore.dev>
In-Reply-To: <498207.patch.92498765b4b6@nixpkgs.nixlore.dev>
References: <498207@nixpkgs.nixlore.dev> <498207.patch.92498765b4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498207#discussion_r2935815913
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tor.nix b/nixos/tests/tor.nix
> @@ -1,30 +1,467 @@
> [...]
> +            port = 9001;
> +          }
> +        ];
> +        SocksPort = 0;
> +        # Only assign circuit-selection flags to non-DA relays.
> +        TestingDirAuthVoteExit = lib.concatStringsSep "," exitNames;
> +        TestingDirAuthVoteGuard = lib.concatStringsSep "," guardNames;
> +        TestingDirAuthVoteHSDir = lib.concatStringsSep "," (relayNames ++ exitNames);

There's a solid chance I'm misreading this comment since I'm not super familiar with the details of how dirauths work, but given that this is in `mkDANode`, is this applying these flags to non-DA relays or DA relays?
