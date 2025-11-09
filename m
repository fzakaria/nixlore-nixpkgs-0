From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.35
Date: Sun, 09 Nov 2025 09:54:31 +0000
Message-ID: <459992.rc2507796031@nixpkgs.nixlore.dev>
In-Reply-To: <459992.rc2507789683@nixpkgs.nixlore.dev>
References: <459992@nixpkgs.nixlore.dev> <459992.rc2507789683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459992#discussion_r2507796031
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

also must have `runHook preInstall` and `runHook postInstall` in the beginning and the end of the installPhase respectively -- phases must remain adjustable
