From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokstat: init at 0.5.0
Date: Mon, 16 Feb 2026 23:16:00 +0000
Message-ID: <490997.rc2814341333@nixpkgs.nixlore.dev>
In-Reply-To: <490997.patch.8856b47851f0@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev> <490997.patch.8856b47851f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997#discussion_r2814341333
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +    dbus
> +  ];
> +
> +  # For keyring support
> +  PKG_CONFIG_PATH = "${dbus.dev}/lib/pkgconfig";

Is this needed? It builds fine on `x86_64-darwin` without this line. If this is needed and Darwin is supported, it  should be gated by `lib.optionalString stdenv.hostPlatform.isDarwin`.
