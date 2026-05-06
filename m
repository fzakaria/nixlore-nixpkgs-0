From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 06 May 2026 17:59:48 +0000
Message-ID: <443747.rc3196574184@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3186408528@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3186408528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3196574184
X-GitHub-Login: philocalyst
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

it's also something that would probably be better suited with subinplace, so we get a failure if something changes.
