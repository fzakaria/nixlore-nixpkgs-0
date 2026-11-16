From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: remove unneeded packages from the bootstrap
Date: Mon, 16 Nov 2026 00:18:34 +0000
Message-ID: <582947.rc4580907819@nixpkgs.nixlore.dev>
In-Reply-To: <582947.patch.f93dc0abfe9e@nixpkgs.nixlore.dev>
References: <582947@nixpkgs.nixlore.dev> <582947.patch.f93dc0abfe9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582947#discussion_r4580907819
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

one note: if https://github.com/NixOS/nixpkgs/pull/543183 does get merged, it may no longer be true that this `zstd` is only used for python. not sure if that's relevant here, just a potential relationship we had in our head. either way, i don't think we use zstd support in python anywhere else in stdenv (or this wouldn't build), so i don't think it does any harm to remove it.

edit: actually, you didn't list zstd as a dropped path, so this might not be relevant anyway :)
