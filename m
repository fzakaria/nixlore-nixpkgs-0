From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Tue, 27 Oct 2026 18:19:54 +0000
Message-ID: <576513.rc4392512603@nixpkgs.nixlore.dev>
In-Reply-To: <576513.rc4342343255@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev> <576513.rc4342343255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#discussion_r4392512603
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
> @@ -41,6 +41,9 @@ let
>          # the linker will make the stack executable.
>          "-DCMAKE_C_FLAGS=-DHAVE_GNU_STACK"
>          "-DTLS_DEFAULT_CA_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt"
> +        # The default OPENSSLDIR is the relative path "etc/ssl", so libcrypto
> +        # would look for its default CA file relative to the current directory.
> +        "-DOPENSSLDIR=${placeholder "out"}/etc/ssl"

Good idea. I fixed the PR to match OpenSSL's approach.
