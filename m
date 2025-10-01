From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-desktopeditors-unwrapped: init at 9.0.4
Date: Wed, 01 Oct 2025 02:57:58 +0000
Message-ID: <431070.rc2393340076@nixpkgs.nixlore.dev>
In-Reply-To: <431070.rc2275823786@nixpkgs.nixlore.dev>
References: <431070@nixpkgs.nixlore.dev> <431070.rc2275823786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431070#discussion_r2393340076
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    glibc
> +    gcc-unwrapped.lib
> +    libudev0-shim
> +    pulseaudio
> +  ];
> +
> +in
> +stdenv.mkDerivation (self: {

As it turns out, `self` in this position is not a derivation, so `finalAttrs` does make more sense. Learned this recently when I tried to get `outPath` and it didn't exist.
