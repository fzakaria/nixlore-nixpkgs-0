From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: remove unneeded packages from the bootstrap
Date: Mon, 16 Nov 2026 00:35:36 +0000
Message-ID: <582947.rc4580967684@nixpkgs.nixlore.dev>
In-Reply-To: <582947.rc4580907819@nixpkgs.nixlore.dev>
References: <582947@nixpkgs.nixlore.dev> <582947.rc4580907819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582947#discussion_r4580967684
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -592,8 +595,15 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
>            pythonAttr = "python3-bootstrap";
> -          zstd = null; # Avoid infinite recursion due to zstd depending on libiconv, which depends on Python via Meson.
>            enableLTO = false;
> +          # Avoid including deps that aren’t needed and aren’t already built in the bootstrap.
> +          withExpat = false;
> +          withGdbm = false;
> +          withMpdecimal = false;
> +          withZstd = false;

Darwin was already disabling zstd by passing `null`. This change just uses the flag for it instead.
