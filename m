From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix static builds
Date: Tue, 20 Oct 2026 18:37:21 +0000
Message-ID: <576043.rc4328783933@nixpkgs.nixlore.dev>
In-Reply-To: <576043.rc4328634818@nixpkgs.nixlore.dev>
References: <576043@nixpkgs.nixlore.dev> <576043.rc4328634818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576043#discussion_r4328783933
X-GitHub-Login: rosscarter154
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

From the [docs](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-dontDisableStatic):

```
dontDisableStatic

By default, when the configure script has --enable-static, the option --disable-static is added to the configure flags.

If this is undesirable, set this variable to true. It is automatically set to true when building statically, for example through pkgsStatic.
```

I think this is fine to leave off because these flags are gated by the stdenv being static which get set when you access the package through pkgsStatic.
