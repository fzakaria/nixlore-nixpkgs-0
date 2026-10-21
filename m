From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Wed, 21 Oct 2026 21:50:22 +0000
Message-ID: <576513.rc4342343255@nixpkgs.nixlore.dev>
In-Reply-To: <576513.patch.9dfc9b9542c6@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev> <576513.patch.9dfc9b9542c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#discussion_r4342343255
X-GitHub-Login: samueldr-at-cyberus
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

Shouldn't this follow the same semantics as the OpenSSL build? It is, after all, supposed to be the compatibility layer with OpenSSL.

See the various `use-etc-ssl-certs.patch` under `pkgs/development/libraries/openssl`.

Additionally, using that patch implies that, for any follow-up, the host system's mitigations for the cert bundle will naturally apply. And additionally-additionally, in the far future, using older (but newer than today) builds of `libressl` will also benefit from the system's up-to-date bundle.

cc @ruuda (maintainer).
