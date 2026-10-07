From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnox: use openssl over vendored version
Date: Wed, 07 Oct 2026 03:16:48 +0000
Message-ID: <571125.rc4202714794@nixpkgs.nixlore.dev>
In-Reply-To: <571125.patch.e1a291a18af1@nixpkgs.nixlore.dev>
References: <571125@nixpkgs.nixlore.dev> <571125.patch.e1a291a18af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571125#discussion_r4202714794
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fn/fnox/package.nix b/pkgs/by-name/fn/fnox/package.nix
> @@ -33,13 +34,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
>    nativeCheckInputs = [ cacert ];
> -  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +  env = {
> +    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +    OPENSSL_NO_VENDOR = 1;

```suggestion
    OPENSSL_NO_VENDOR = true;
```
