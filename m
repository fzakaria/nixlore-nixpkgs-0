From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport staging-26.05] libressl: add 4.3.1, remove unsupported 4.1.2, add myself as maintainer
Date: Thu, 25 Jun 2026 18:45:23 +0000
Message-ID: <521158.rc3476852768@nixpkgs.nixlore.dev>
In-Reply-To: <521158.rc3466717819@nixpkgs.nixlore.dev>
References: <521158@nixpkgs.nixlore.dev> <521158.rc3466717819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521158#discussion_r3476852768
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
> @@ -58,6 +61,22 @@ let
> [...]
>        doCheck = !(stdenv.hostPlatform.isPower64 || stdenv.hostPlatform.isRiscV);
>        preCheck = ''
> +        # Bail if any shared object has executable stack enabled. This can
> +        # happen when an object produced from an assmbly file in libcrypto is
> +        # missing a .note.GNU-stack section. An executable stack is dangerous
> +        # and unintentional, but without this check the derivation will build
> +        # and even run if W^X is not enforced; it would fail dangerously.
> +        objdump -p **/*.so | awk '

Makes sense. Thanks for catching this, I’ll submit a to PR gate the check. **Edit**: https://github.com/NixOS/nixpkgs/pull/535370

> Curiously this is not present on [master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libressl/default.nix) and [nixpkgs-unstable](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/by-name/li/libressl/default.nix).

It did not yet land in master, staging has been staging for a long time …
