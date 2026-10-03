From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:24:53 +0000
Message-ID: <564752.rc4175145439@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175145439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  # `cargo test` unifies telio's own [dev-dependencies] features (notably
> +  # telio-wg's "test-adapter", which swaps the real adapter::start() for a
> +  # stub that always fails outside of the test harness) onto the *same*
> +  # target/release directory as the plain build -- it re-links libtelio.so
> +  # in place with the test-feature-unified version, silently shipping a
> +  # .so whose production adapter startup always returns Adapter(RestartFailed).
> +  # Stash the real release artifact right after buildPhase, before checkPhase
> +  # gets a chance to overwrite it.

```suggestion
  # save shared object before cargo test relinks it with a test only variant
```
