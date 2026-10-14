From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Wed, 14 Oct 2026 06:31:19 +0000
Message-ID: <498572.c6162391410@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-6162391410
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It succeeded on my laptop after a nearly 15 hours build 😅 

```console
helium> '/nix/store/nx2f6208vcj9bix07qs38pvkwiyhjc2a-helium-155.0.8059.39-sandbox' -> '/nix/store/ngbfmjsq2pz6sxmy91iilmpsblbg9jsq-helium-unwrapped-155.0.8059.39-sandbox'

________________________________________________________
Executed in  866.78 mins    fish           external
   usr time  163.45 secs    0.00 millis  163.45 secs
   sys time   53.99 secs    1.82 millis   53.99 secs
```

If anyone would like to test this Helium version, feel free to use this binary cache: https://app.cachix.org/cache/helium-flake

```console
cachix push helium-flake ./result* 
Pushing 4 paths (335 are already present) using zstd to cache helium-flake ⏳

✓ /nix/store/ngbfmjsq2pz6sxmy91iilmpsblbg9jsq-helium-unwrapped-155.0.8059.39-sandbox (19.52 KiB)
✓ /nix/store/nx2f6208vcj9bix07qs38pvkwiyhjc2a-helium-155.0.8059.39-sandbox (200.00 B)
✓ /nix/store/3xniyr6593klpnp5q4vd5di1y42lw2gp-helium-unwrapped-155.0.8059.39 (695.58 MiB)
✓ /nix/store/i2di2d4d710qr2g9zz12s33zkns2ba46-helium-155.0.8059.39 (4.19 KiB)

All done.
```

Try it out with this one-liner:

```console
nix run github:gvolpe/nix-config#helium
```

Here are the relevant changes in my overlay to get this building: https://github.com/gvolpe/nix-config/commit/7a032ef3a22fd2ddc93f8b2a6abcc02f4e8dc706
