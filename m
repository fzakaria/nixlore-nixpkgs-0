From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Wed, 08 Jul 2026 08:16:53 +0000
Message-ID: <533815.rc3542326575@nixpkgs.nixlore.dev>
In-Reply-To: <533815.rc3537103174@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.rc3537103174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3542326575
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nix-update-script,
> +}:
> +let
> +  # wild is only used on Linux tier-1 arches.
> +  hasWild =
> +    stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64);
> +  stdenv' = if hasWild then useWildLinker stdenv else stdenv;
> +  buildRustPackage = rustPlatform.buildRustPackage.override { stdenv = stdenv'; };

documentation is often lacking. committers experience in prs and parts of nixpkgs is different too, part of why we have multiple committers to keep others in check. i just happened to recall this PR having been around at the time. i think it was when aformentioned reviewer lost their commit bit so they might not have been aware :woman_shrugging:
