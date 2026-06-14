From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blesh: build from source
Date: Sun, 14 Jun 2026 12:39:53 +0000
Message-ID: <530376.rc3409543583@nixpkgs.nixlore.dev>
In-Reply-To: <530376.patch.946ec48ea11b@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev> <530376.patch.946ec48ea11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376#discussion_r3409543583
X-GitHub-Login: matthiasbeyer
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

I would rather see this in a patch that is applied in the patchphase.

As far as I can see, this is patching the sources of the package _in functionality_. IMHO these changes should be `.patch` files that are applied.

Would you please move this to a patch?
Maybe this is also something that we can take from or contribute to upstream... 🤔
