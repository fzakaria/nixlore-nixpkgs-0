From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Sun, 18 Jan 2026 12:22:11 +0000
Message-ID: <480855.rc2702370622@nixpkgs.nixlore.dev>
In-Reply-To: <480855.rc2701446749@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev> <480855.rc2701446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#discussion_r2702370622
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

This sounds like a nice solution. I think the only remaining downside compared to all-packages.nix is it's possible to use the "unmodified" `gtk3` by accident, but I don't think it should be a blocker, the only fix I see now is the alternative `overrides.nix` next to `package.nix` which you mentioned in your RFC.

What's your opinion @emilazy (https://github.com/NixOS/nixpkgs/pull/474456#issuecomment-3734811572), do you think this pattern could be used for other packages to combat the by-name limitations?
