From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Thu, 09 Oct 2025 15:20:20 +0000
Message-ID: <449871.rc2417113511@nixpkgs.nixlore.dev>
In-Reply-To: <449871.rc2413826464@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev> <449871.rc2413826464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#discussion_r2417113511
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airspy/package.nix b/pkgs/by-name/ai/airspy/package.nix
> @@ -30,7 +30,10 @@ stdenv.mkDerivation rec {
>    doInstallCheck = true;
>    buildInputs = [ libusb1 ];
>  
> -  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DINSTALL_UDEV_RULES=ON" ];
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +  ]
> +  ++ (lib.optionals stdenv.hostPlatform.isLinux [ "-DINSTALL_UDEV_RULES=ON" ]);

I like it but I don't think this is the PR where it should be addressed. Here I just try to make the packages build again.
To be fair I may have used `(lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")` everywhere but I preferred to stay coherent with each package (none of them was using the `lib.cmake*`utiities).
Otherwise I may use the those utilities but at this point I should use them for all the packages and for all the various cmake flags.
