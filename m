From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bat-extras: 2024.08.24 -> 2024.08.24-unstable-2025-02-22
Date: Fri, 24 Oct 2025 15:34:33 +0000
Message-ID: <454542.rc2461043378@nixpkgs.nixlore.dev>
In-Reply-To: <454542.patch.78f92255c2cf@nixpkgs.nixlore.dev>
References: <454542@nixpkgs.nixlore.dev> <454542.patch.78f92255c2cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454542#discussion_r2461043378
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/modules/batpipe.nix b/pkgs/tools/misc/bat-extras/modules/batpipe.nix
> @@ -1,9 +1,21 @@
> [...]
> +    less
> +    procps
> +  ];
> +
> +  patches = [
> +    ../patches/batpipe-skip-outdated-test.patch
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isDarwin ../patches/batpipe-skip-detection-tests.patch;

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ ../patches/batpipe-skip-detection-tests.patch ];
```
I’d suggest making consistent use of `lib.optionals`, this single `lib.optional` sticks out like a sore thumb 😅.
