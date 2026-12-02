From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: fix loongarch64-linux build
Date: Wed, 02 Dec 2026 12:18:26 +0000
Message-ID: <591421.rc4769383495@nixpkgs.nixlore.dev>
In-Reply-To: <591421.patch.e38770090bae@nixpkgs.nixlore.dev>
References: <591421@nixpkgs.nixlore.dev> <591421.patch.e38770090bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591421#discussion_r4769383495
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -281,6 +281,9 @@ stdenv.mkDerivation (
>        libjpeg8.out
>        pipewire
>        libei
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [
> +      libpulseaudio

A comment explaining this is probably in order, otherwise seems fine to me
