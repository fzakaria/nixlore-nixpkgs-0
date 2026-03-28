From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Sat, 28 Mar 2026 14:37:30 +0000
Message-ID: <503803.rc3004899334@nixpkgs.nixlore.dev>
In-Reply-To: <503803.rc3004810775@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.rc3004810775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3004899334
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +24,48 @@
> [...]
>    nix-update-script,
> +  unzip,
>    enableSystemdResolved ? true,
>  }:
> -
> +let
> +  # Derived from subprojects/fmt.wrap
> +  libfmt = fetchFromGitHub {

I didn't see this package before. I have a [diff](https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3003882871) that uses the source from the existing package, but I don't know how to get this working with meson subprojects other than just copying the source. Does that diff make sense, or is there another way to get this working?
