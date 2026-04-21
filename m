From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clevis: build and wrap clevis-luks-askpass and add boot.initrd.clevisLuksAskpass module
Date: Tue, 21 Apr 2026 03:06:02 +0000
Message-ID: <491919.rc3114792979@nixpkgs.nixlore.dev>
In-Reply-To: <491919.patch.fdc60ea709ef@nixpkgs.nixlore.dev>
References: <491919@nixpkgs.nixlore.dev> <491919.patch.fdc60ea709ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491919#discussion_r3114792979
X-GitHub-Login: Ericson2314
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

I think there might be a nicer way to do this with the `[binaries]` second of a machine file?
