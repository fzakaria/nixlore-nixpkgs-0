From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix static builds
Date: Tue, 20 Oct 2026 18:22:19 +0000
Message-ID: <576043.rc4328634818@nixpkgs.nixlore.dev>
In-Reply-To: <576043.patch.c9714d08f12d@nixpkgs.nixlore.dev>
References: <576043@nixpkgs.nixlore.dev> <576043.patch.c9714d08f12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576043#discussion_r4328634818
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -126,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
>        "--disable-policy"
>        # uses fallocate
>        "--disable-tcti-libtpms"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isStatic [
> +      "--enable-nodl"

Do you also need an `--enable-static` here?

And possibly a `dontDisableStatic = stdenv.hostPlatform.isStatic;` later as part of the argument to mkDerivation?
