From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36 and fetch patches from salsa
Date: Fri, 28 Nov 2025 17:51:11 +0000
Message-ID: <465685.rc2572238067@nixpkgs.nixlore.dev>
In-Reply-To: <465685.patch.1df3a50dbbb6@nixpkgs.nixlore.dev>
References: <465685@nixpkgs.nixlore.dev> <465685.patch.1df3a50dbbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465685#discussion_r2572238067
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
> @@ -1,30 +1,27 @@
> [...]
> -    url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${vanillaVersion}.orig.tar.gz";
> -    sha256 = "0p9ilj4v96q32klavx0phw9va21fjp8vpk11nbh6v2ppxnnxfhwm";
> -  };
> -
> -  debian = fetchurl {
> -    url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${version}.debian.tar.xz";
> -    hash = "sha256-Lykjyu4hKDS/DqQ8JAFhKDffHrbJ9W1gjBKNpdaNRew=";
> +  src = fetchFromGitLab {

I wonder if it would be slightly better to take `src` from http://ftp.porcupine.org/pub/security/tcp_wrappers_7.6.tar.gz and only rely on the Debian repo for the patches
