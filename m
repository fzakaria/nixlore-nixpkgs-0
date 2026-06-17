From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3: 1.0.9 -> 1.1.0
Date: Wed, 17 Jun 2026 11:07:36 +0000
Message-ID: <532611.rc3427616603@nixpkgs.nixlore.dev>
In-Reply-To: <532611.patch.b57324890f06@nixpkgs.nixlore.dev>
References: <532611@nixpkgs.nixlore.dev> <532611.patch.b57324890f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532611#discussion_r3427616603
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3/package.nix b/pkgs/by-name/t3/t3/package.nix
> @@ -8,13 +8,14 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "flox";
>      repo = "t3";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-42T0qQ3zK1jTRU+gcBzEet5rHZ6QuknCbPdbGPNlETI=";
> +    hash = "sha256-49nmFvyA5HtX0rTqG4vrCdQPo78HMF7wIN4StItShB4=";
> +    postFetch = "rm -f $out/.flox/env/manifest.lock";
>    };

For the record, i've been able to build the source drv locally (albeit with a different hash) without messing with the `postFetch`. 
```
nix-repl> :b fetchFromGitHub { owner = "flox";  repo = "t3"; tag = "v1.1.0"; hash = "sha256-49nmFvyA5HtX0rTqG4vrCdQPo78HMF7wIN4StItShB4="; }
error: hash mismatch in fixed-output derivation '/nix/store/xmpy1vq3k740zmfrxzz4z74sfp1vcj0z-source.drv':
         specified: sha256-49nmFvyA5HtX0rTqG4vrCdQPo78HMF7wIN4StItShB4=
            got:    sha256-5m1M3fPjsbmf5zNMoCzR3R+dm0fBYKoe3pZc2ukJCYg=
error: build of resolved derivation '/nix/store/xmpy1vq3k740zmfrxzz4z74sfp1vcj0z-source.drv' failed
[0 built (1 failed), 0.0 KiB DL]
nix-repl> :b fetchFromGitHub { owner = "flox";  repo = "t3"; tag = "v1.1.0"; hash = "sha256-5m1M3fPjsbmf5zNMoCzR3R+dm0fBYKoe3pZc2ukJCYg="; }

This derivation produced the following outputs:
  out -> /nix/store/bbll9a6qcy7d8a63bnrsbrhyib9fap94-source

nix-repl>
```
