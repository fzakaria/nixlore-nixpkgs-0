From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blesh: build from source
Date: Mon, 15 Jun 2026 01:32:02 +0000
Message-ID: <530376.rc3410624629@nixpkgs.nixlore.dev>
In-Reply-To: <530376.rc3409543583@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev> <530376.rc3409543583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376#discussion_r3410624629
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
> @@ -26,11 +26,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      substituteInPlace ble.pp \
>        --replace-fail \
>          'local ver=''${BLE_VERSINFO[0]}.''${BLE_VERSINFO[1]}' \
> -        'local ver=$BLE_VERSION'
> +        'local ver=$BLE_VERSION' \
> +      --replace-fail \
> +        'function ble/base/initialize-runtime-directory/.base {' \
> +        'function ble/base/initialize-runtime-directory/.base { return 1'

@matthiasbeyer Done. Both source patches are now `.patch` files applied in the patch phase (`fix-cache-invalidation.patch`, `skip-readonly-runtime-dir.patch`).

I made `skip-readonly-runtime-dir.patch` a write-check guard so it's easier to propose upstream.
I'm planning to open an issue upstream about `skip-readonly-runtime-dir.patch`.

Could you take another look?
