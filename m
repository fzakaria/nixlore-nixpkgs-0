From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josh: 26.05.08 -> 26.08.28
Date: Sun, 06 Dec 2026 10:46:50 +0000
Message-ID: <598217.rc4816383689@nixpkgs.nixlore.dev>
In-Reply-To: <598217.patch.9ba26ba43aa7@nixpkgs.nixlore.dev>
References: <598217@nixpkgs.nixlore.dev> <598217.patch.9ba26ba43aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598217#discussion_r4816383689
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/josh/package.nix b/pkgs/by-name/jo/josh/package.nix
> @@ -21,27 +23,36 @@ rustPlatform.buildRustPackage {
> [...]
>      openssl
> +    aws-lc
>    ];
>  
> +  # reqwest uses rustls-platform-verifier to locate system certificates; the
> +  # build sandbox has no /etc/ssl/certs, which makes Client::builder() fail with
> +  # "builder error" (the axum integration tests hit this).
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

put `cacert` in `nativeBuildInputs` instead, its setup hook should take care of this. Ideally `nativeCheckInputs` should be used, even.
