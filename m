From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20260322 -> 20260422
Date: Thu, 23 Apr 2026 17:42:19 +0000
Message-ID: <512845.rc3132679024@nixpkgs.nixlore.dev>
In-Reply-To: <512845.patch.3c2ecc0e87dd@nixpkgs.nixlore.dev>
References: <512845@nixpkgs.nixlore.dev> <512845.patch.3c2ecc0e87dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512845#discussion_r3132679024
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parallel/package.nix b/pkgs/by-name/pa/parallel/package.nix
> @@ -56,6 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Force run `check` instead of the `tests` target, because the `test` target depends on a private testsuite.
> +  # The reason `check` isn't used by default is due to it failing when selecting the target to run. (due to stdenv not overriding the Makefiles SHELL variable from `/bin/bash`).
> +  #
> +  # See:
> +  #   https://github.com/NixOS/nixpkgs/blob/ef4f672aa2be8b268a4280e8e2a68cd97a4cf67b/pkgs/stdenv/generic/setup.sh#L1541
> +  #   https://github.com/NixOS/nixpkgs/blob/ef4f672aa2be8b268a4280e8e2a68cd97a4cf67b/pkgs/stdenv/generic/setup.sh#L1555
> +  checkTarget = "check";

This is only needed now because they only set `SHELL = /bin/bash` inside the Makefile since this version.
