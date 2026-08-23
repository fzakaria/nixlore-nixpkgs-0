From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyauth: 0.8.0 -> 1.0.3
Date: Sun, 23 Aug 2026 20:29:56 +0000
Message-ID: <555674.rc3839521434@nixpkgs.nixlore.dev>
In-Reply-To: <555674.patch.fd2edaf4168e@nixpkgs.nixlore.dev>
References: <555674@nixpkgs.nixlore.dev> <555674.patch.fd2edaf4168e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555674#discussion_r3839521434
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
> @@ -31,11 +33,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    strictDeps = true;
>  
> +  nativeCheckInputs = [
> +    cacert
> +  ];
> +
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +

Isn't there a hook/helper for that?
