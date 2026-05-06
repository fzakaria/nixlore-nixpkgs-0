From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Wed, 06 May 2026 20:26:23 +0000
Message-ID: <514876.rc3197276973@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3197276973
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  lib,
> +  stdenv,
> +
> +  autoconf,
> +  automake116x,
> +  cddlib,
> +  gmpxx,
> +  libtool,

```suggestion
  autoreconfHook,
  cddlib,
  gmpxx,
```
As far as I can tell, your `preConfigure` step and manual pulling in of `autoconf`, `automake` etc. can be replaced by Nixpkgs' `autoreconfHook`.

This applies to `matchic`, `mathicgb`, and `memtailor` as well.
