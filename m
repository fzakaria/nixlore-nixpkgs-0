From: "sectore" <sectore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vhs: recording failed (ttyd: navigation failed)
Date: Wed, 17 Jun 2026 19:44:08 +0000
Message-ID: <532638.c4734542554@nixpkgs.nixlore.dev>
In-Reply-To: <532638@nixpkgs.nixlore.dev>
References: <532638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532638#issuecomment-4734542554
X-GitHub-Login: sectore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Attempting to run vhs has broken since [the commit that upgrades vhs from v0.10.0 > v0.11.0](https://github.com/NixOS/nixpkgs/commit/b5ca3ee563ddfe718cfbaebb02a519059cc5110c). Fails due to a ttyd error which refuses a connection.

Not sure if that ^ commit broke it. 

I have just tried to update [`flake.nix`](https://github.com/sectore/timr-tui/blob/main/flake.nix) of [`timr-tui`](https://github.com/sectore/timr-tui/) to replace a [custom build of `vhs`](https://github.com/sectore/timr-tui/blob/d27dabd15993455b25a6d50483a9cc6afc5e5af1/flake.nix#L49-L80) for using latest `pkgs.vhs` (version 0.11.0). It failed with a similar error: 

```sh
vhs demo/timer.tape
File: demo/timer.tape
could not open ttyd: navigation failed: net::ERR_CONNECTION_REFUSED
recording failed
```

After reverting back to the custom build of `vhs`, but still using latest pinned `nixpkgs`, it failed again (same error).

However, using my previous **pinned nixpkgs from few days ago (`2026-06-06`) it works** with `pkgs.vhs` (version 0.11.0) or with my custom build.

Pinned `nixpkgs` before/after running `nix flake update`: 

```sh
nix flake update

[...]

• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/a799d3e3886da994fa307f817a6bc705ae538eeb?narHash=sha256-3av0pIjlOWQ6rDbNOmpUSvbNnJkGORQKKjb4LtCZsIY%3D' (2026-06-06)
  → 'github:NixOS/nixpkgs/567a49d1913ce81ac6e9582e3553dd90a955875f?narHash=sha256-lrp67w8AulE9Ks53n27I45ADSzbOCn4H%2BCNW1Ck8B%2B8%3D' (2026-06-16)
```

More investigation is needed to find the commit, which broke `nixpkgs` + `vhs` between 2026-06-06 - 2026-06-16.
