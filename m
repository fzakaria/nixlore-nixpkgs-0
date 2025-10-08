From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Wed, 08 Oct 2025 13:15:04 +0000
Message-ID: <449871.rc2413826464@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#discussion_r2413826464
X-GitHub-Login: sikmir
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

```suggestion
    (lib.cmakeBool "INSTALL_UDEV_RULES" stdenv.hostPlatform.isLinux)
  ];
```
