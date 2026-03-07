From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:13:57 +0000
Message-ID: <497402.rc2900694435@nixpkgs.nixlore.dev>
In-Reply-To: <497402.patch.b077f0d1170e@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.patch.b077f0d1170e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900694435
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -94,16 +94,22 @@ builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash
> [...]
> +  #  backend = "rqbit";
> +  #  inherit (flattened) postFetch;
> +  #};
> +  #magnet-link-rqbit = {
> +  #  inherit (magnet) url;
> +  #  backend = "rqbit";
> +  #  inherit (flattened) postFetch;
> +  #};

I don't think it's a problem for tests to emit warnings, so I don't think it's necessary for these tests to be disabled. Lots of tests emit warnings when they're evaluated, and in plenty of cases the tests will always be expected to emit warnings because they're testing the behaviour of the thing that's being warned about.

If a warning should actually result in a test failure, I'd expect we'd contrive to ensure the test actually failed in that scenario.
