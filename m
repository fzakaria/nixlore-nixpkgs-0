From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.35
Date: Sun, 09 Nov 2025 09:47:51 +0000
Message-ID: <459992.rc2507789683@nixpkgs.nixlore.dev>
In-Reply-To: <459992.patch.f640ab99a9d1@nixpkgs.nixlore.dev>
References: <459992@nixpkgs.nixlore.dev> <459992.patch.f640ab99a9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459992#discussion_r2507789683
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "QUsb2snes.pro"
> +    "CONFIG+=release"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp QUsb2Snes $out/bin/
> +  '';

there's so much more they provide:
- desktop entry + icon: https://github.com/Skarsnik/QUsb2snes/blob/a7434fd0d945227928225e86663011c26403e713/sqpackager_unix_installer.sh#L115-L117
- manpage: https://github.com/Skarsnik/QUsb2snes/blob/a7434fd0d945227928225e86663011c26403e713/sqpackager_unix_installer.sh#L124-L125 (don't `gzip` it, do `installManPage --name QUsb2Snes.1 QUsb2Snes.manpage.1`[^1], `fixupPhase` takes care of compressing manpages)

[^1]: https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installmanpage
