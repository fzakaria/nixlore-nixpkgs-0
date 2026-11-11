From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Wed, 11 Nov 2026 20:12:24 +0000
Message-ID: <577087.rc4542784175@nixpkgs.nixlore.dev>
In-Reply-To: <577087.rc4447607067@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev> <577087.rc4447607067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#discussion_r4542784175
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
> @@ -2,62 +2,106 @@
> [...]
> -  patches = [
> -    ./xdg-install-patch.diff
> -  ];
> +  # The default macOS target is the Xcode-only Cocoa app, and the install
> +  # target needs the Linux-only thumbnailer, so build the SDL frontend only.
> +  buildFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "sdl" ];
> +
> +  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''

Tested and left a comment with my opinion.
