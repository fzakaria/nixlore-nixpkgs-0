From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Tue, 05 May 2026 06:20:34 +0000
Message-ID: <443747.rc3186406411@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3186406411
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +  ];
> +
> +  preInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p "$out"/Library/LaunchDaemons

Consider patching the `install-osx` target of `Makefile.in` instead. Ditto for xinetd (if applicable)
