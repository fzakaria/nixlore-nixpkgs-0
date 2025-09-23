From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Tue, 23 Sep 2025 07:29:01 +0000
Message-ID: <445407.rc2371428087@nixpkgs.nixlore.dev>
In-Reply-To: <445407.rc2371359102@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.rc2371359102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2371428087
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
> @@ -47,6 +49,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      karabiner-dk.override ({
> +        driver-version = builtins.readFile "${
> +          runCommand "darwin-driver-version" { } ''
> +            DRIVER_FOLDER="$(find "${finalAttrs.cargoDeps}" -type d -name "karabiner-driverkit-*" )"
> +            cat "$DRIVER_FOLDER/c_src/Karabiner-DriverKit-VirtualHIDDevice/version.json" | ${lib.getExe jq} --raw-output .package_version | tr -d '\n' > $out
> +          ''
> +
> +        }";

like not pin the version?, what do you mean?
