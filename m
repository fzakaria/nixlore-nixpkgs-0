From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: move LDFLAGS into env for structuredAttrs
Date: Wed, 07 Jan 2026 20:14:12 +0000
Message-ID: <473918.rc2669941311@nixpkgs.nixlore.dev>
In-Reply-To: <473918.patch.e6865860d145@nixpkgs.nixlore.dev>
References: <473918@nixpkgs.nixlore.dev> <473918.patch.e6865860d145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473918#discussion_r2669941311
X-GitHub-Login: wolfgangwalther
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

Needs a rebase, seems like the guile 2.0 file already has `env` defined somewhere else on the target branch, so this breaks eval & co. in the queue.
