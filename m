From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 19 Nov 2026 03:47:46 +0000
Message-ID: <577286.rc4624082011@nixpkgs.nixlore.dev>
In-Reply-To: <577286.patch.c543a661a0cf@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.patch.c543a661a0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4624082011
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_12;
> +    fetcherVersion = 5;
> +    hash = "sha256-oCF8B2mrzt25/Qgjnqlf0amy7xGV31xiUlYLRm9HxEA=";
> +  };
> +
> +  # the rust crates are compiled to wasm for the frontend,
> +  # sable-desktop reuses them for its native build

You can simply drop this comment, it's clear from the context that we're building a frontend package that also uses Rust in a few places. The comment doesn't really add anything, especially since we don't have sable-desktop yet.
