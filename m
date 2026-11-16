From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: remove unneeded packages from the bootstrap
Date: Mon, 16 Nov 2026 00:37:13 +0000
Message-ID: <582947.rc4580973265@nixpkgs.nixlore.dev>
In-Reply-To: <582947.rc4580907819@nixpkgs.nixlore.dev>
References: <582947@nixpkgs.nixlore.dev> <582947.rc4580907819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582947#discussion_r4580973265
X-GitHub-Login: whispersofthedawn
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

…i completely glossed over that when i was leaving that comment. thanks :3
