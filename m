From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: move LDFLAGS into env for structuredAttrs
Date: Wed, 07 Jan 2026 20:39:39 +0000
Message-ID: <473918.rc2670004991@nixpkgs.nixlore.dev>
In-Reply-To: <473918.rc2669941311@nixpkgs.nixlore.dev>
References: <473918@nixpkgs.nixlore.dev> <473918.rc2669941311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473918#discussion_r2670004991
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
> @@ -94,9 +94,9 @@ builder rec {
> [...]
>  
>    # don't have "libgcc_s.so.1" on darwin
> -  LDFLAGS = lib.optionalString (
> -    !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl
> -  ) "-lgcc_s";
> +  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) {
> +    LDFLAGS = "-lgcc_s";
> +  };

Yeah, looks like a gcc15 compatibility flag was added. Rebased and merged the attrsets.
