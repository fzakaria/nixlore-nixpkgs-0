From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipp-usb: fix man page being installed into double PREFIX, use --replace-fail everywhere
Date: Sun, 09 Nov 2025 02:03:13 +0000
Message-ID: <459857.rc2507448439@nixpkgs.nixlore.dev>
In-Reply-To: <459857.patch.f9d65f372b63@nixpkgs.nixlore.dev>
References: <459857@nixpkgs.nixlore.dev> <459857.patch.f9d65f372b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459857#discussion_r2507448439
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipp-usb/package.nix b/pkgs/by-name/ip/ipp-usb/package.nix
> @@ -21,11 +21,13 @@ buildGoModule rec {
> [...]
> -    substituteInPlace Makefile --replace "install: all" "install: man"
> -    substituteInPlace systemd-udev/ipp-usb.service --replace "/sbin" "$out/bin"
> -    for i in Makefile paths.go ipp-usb.8.md; do
> -      substituteInPlace $i --replace "/usr" "$out"
> -      substituteInPlace $i --replace "/var/ipp-usb" "/var/lib/ipp-usb"
> +    substituteInPlace Makefile \
> +      --replace-fail "install: all" "install: man" \
> +      --replace-fail "/usr/" "/"

Note: the fix is removing `substituteInPlace Makefile --replace "/usr" "$out"`
