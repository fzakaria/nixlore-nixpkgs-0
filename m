From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Sat, 17 Jan 2026 20:03:19 +0000
Message-ID: <480855.rc2701446749@nixpkgs.nixlore.dev>
In-Reply-To: <480855.patch.1ce9f2340c9d@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev> <480855.patch.1ce9f2340c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#discussion_r2701446749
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

This is another example for https://github.com/NixOS/rfcs/pull/192#discussion_r2683573412.

For this case (and for `libcryptui`) I think this is harmless, because the user can change to override `gtk3-x11` instead of `gtk3` if they are on darwin. In practice, most likely no one overrides this specific dependency.
