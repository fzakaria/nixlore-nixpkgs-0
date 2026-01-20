From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Tue, 20 Jan 2026 20:32:15 +0000
Message-ID: <480855.rc2709973853@nixpkgs.nixlore.dev>
In-Reply-To: <480855.rc2701446749@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev> <480855.rc2701446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#discussion_r2709973853
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keybinder3/package.nix b/pkgs/by-name/ke/keybinder3/package.nix
> @@ -37,7 +38,7 @@ stdenv.mkDerivation rec {
>      gobject-introspection
>    ];
>    buildInputs = [
> -    gtk3
> +    (if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3)

> Do you think having `gtk3' ? if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3` in the function arguments would work?

Let's go with this
