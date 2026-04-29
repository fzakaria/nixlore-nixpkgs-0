From: "cotrone" <cotrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clevis: build and wrap clevis-luks-askpass and add boot.initrd.clevisLuksAskpass module
Date: Wed, 29 Apr 2026 04:10:48 +0000
Message-ID: <491919.rc3158528876@nixpkgs.nixlore.dev>
In-Reply-To: <491919.rc3114792979@nixpkgs.nixlore.dev>
References: <491919@nixpkgs.nixlore.dev> <491919.rc3114792979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491919#discussion_r3158528876
X-GitHub-Login: cotrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -74,11 +77,26 @@ stdenv.mkDerivation (finalAttrs: {
>    # The xargs command is a little bit convoluted because a simpler version would
>    # be vulnerable to code injection. This hint is a courtesy of Stack Exchange:
>    # https://unix.stackexchange.com/a/267438
> +  #
> +  # Meson's find_program only searches paths relative to the build prefix

This is removed now. I didn't see clevis release v22 that changes how systemd is discovered and it now works without this patch. I rebased the commit on the commit that has clevis v22.
