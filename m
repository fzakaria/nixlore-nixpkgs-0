From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Fri, 20 Mar 2026 05:29:49 +0000
Message-ID: <500513.rc2964057443@nixpkgs.nixlore.dev>
In-Reply-To: <500513.rc2943379964@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.rc2943379964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2964057443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -1,14 +1,14 @@
> [...]
> -  nixosTests,
> +  lib,
>    nix-update-script,
> -  testers,
> +  nixosTests,
> +  pandoc,
> +  rustPlatform,
> +  stdenvNoCC,

> using regular string variables from the regular stdenv still wouldn't pull it in.

That was not my concern.

> This change has no functional purpose

That's why I consider it a cleanup.  Consider `stdenvNoCC` $\in$ `stdenv`, and we are not using `stdenv` for the sake of using the C compiler within it.  Therefore, `stdenvNoCC` is more appropriate here stylistically.
