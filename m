From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: test: Build out a private Tor network to make test end-to-end
Date: Sun, 15 Mar 2026 10:58:40 +0000
Message-ID: <498207.rc2936591498@nixpkgs.nixlore.dev>
In-Reply-To: <498207.rc2935815913@nixpkgs.nixlore.dev>
References: <498207@nixpkgs.nixlore.dev> <498207.rc2935815913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498207#discussion_r2936591498
X-GitHub-Login: jpds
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

The DAs are applying the options to the non-DA nodes. Technically, the DAs could also be guards/middle, but for the test I made them dedicated to just their role - improved the comment a bit.
