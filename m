From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Mon, 07 Sep 2026 19:23:20 +0000
Message-ID: <435936.rc3952191085@nixpkgs.nixlore.dev>
In-Reply-To: <435936.rc3951978486@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev> <435936.rc3951978486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#discussion_r3952191085
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ip2location/default.nix b/pkgs/development/python-modules/ip2location/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "IP2Location" ];
> +
> +  meta = {
> +    description = "IP geolocation library that enables the user to find the several information regarding the address";
> +    homepage = "www.ip2location.com";

Tests would require a database which is not vendored in the pypi package, we could probably fetch the free database from ip2location directly. However in the c mappings tests are disabled as well, see: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ip/ip2location-c/package.nix#L25-L26
