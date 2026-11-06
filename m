From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Fri, 06 Nov 2026 10:55:48 +0000
Message-ID: <481455.rc4491669105@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4491669105
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "out"
> +    "gui"
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $gui/bin
> +    mv $out/bin/cfait-gui $gui/bin/cfait-gui
> +  '';

The upstream project supplies a [desktop file](https://codeberg.org/trougnouf/cfait/src/branch/master/assets/cfait.desktop) and [logo](https://codeberg.org/trougnouf/cfait/src/branch/master/assets/cfait.svg) for the GUI, these should be installed as part of `$gui` so that the application shows up in desktop environments, launchers, etc.
