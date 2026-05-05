From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Tue, 05 May 2026 06:21:11 +0000
Message-ID: <443747.rc3186408528@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3186408528
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "install"
> +  ]
> +  ++ lib.optionals systemdSupport [
> +    "install-systemd"
> +  ];
> +
> +  postInstall = lib.optionalString systemdSupport ''
> +    sed -i '/User=nobody/d' "$out"/lib/systemd/system/gophernicus@.service

Can this be moved to `postPatch` and made unconditional?
