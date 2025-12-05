From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: Disable tests in ppc64
Date: Fri, 05 Dec 2025 01:46:08 +0000
Message-ID: <467849.rc2591131747@nixpkgs.nixlore.dev>
In-Reply-To: <467849.patch.4fa2ca3817d8@nixpkgs.nixlore.dev>
References: <467849@nixpkgs.nixlore.dev> <467849.patch.4fa2ca3817d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467849#discussion_r2591131747
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>      &&
>        # https://gitlab.freedesktop.org/wayland/wayland-protocols/-/issues/48
>        stdenv.hostPlatform.linker == "bfd"
> +    &&
> +      # Even with bfd linker, the above issue occurs on platforms with stricter linker requirements
> +      # https://gitlab.freedesktop.org/wayland/wayland-protocols/-/issues/48#note_1453201
> +      !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian)

The quote mentions that this issue occurs in aarch64 and ppc64, but it seems that aarch64 no longer has this problem.
