From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Mon, 02 Nov 2026 20:53:43 +0000
Message-ID: <577087.rc4447607067@nixpkgs.nixlore.dev>
In-Reply-To: <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev> <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#discussion_r4447607067
X-GitHub-Login: evanwporter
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

how do you know this works w/o a darwin machine
