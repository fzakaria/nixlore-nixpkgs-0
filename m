From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: fix forced system dependencies
Date: Thu, 29 Oct 2026 23:39:54 +0000
Message-ID: <580676.rc4419019748@nixpkgs.nixlore.dev>
In-Reply-To: <580676.patch.38ed9802ed2a@nixpkgs.nixlore.dev>
References: <580676@nixpkgs.nixlore.dev> <580676.patch.38ed9802ed2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580676#discussion_r4419019748
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -20,8 +20,7 @@
>    mimalloc,
>    jemalloc,
>    rust-jemalloc-sys,
> -  # Another alternative is to try `mimalloc`
> -  polarsMemoryAllocator ? mimalloc, # polarsJemalloc,
> +  polarsMemoryAllocator ? polarsJemalloc, # polarsJemalloc,

```suggestion
  polarsMemoryAllocator ? polarsJemalloc, # mimalloc (cf. meta.problems),
```

But anycase, thanks for handling!..
