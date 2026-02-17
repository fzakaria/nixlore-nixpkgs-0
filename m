From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokstat: init at 0.5.0
Date: Tue, 17 Feb 2026 08:03:04 +0000
Message-ID: <490997.rc2815506839@nixpkgs.nixlore.dev>
In-Reply-To: <490997.rc2814341333@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev> <490997.rc2814341333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997#discussion_r2815506839
X-GitHub-Login: pbek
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

Needed for Linux keyring access, I'll add a `lib.optionalString stdenv.hostPlatform.isLinux`.
