From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Mon, 30 Mar 2026 19:50:39 +0000
Message-ID: <501802.rc3011872800@nixpkgs.nixlore.dev>
In-Reply-To: <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev> <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802#discussion_r3011872800
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1126,13 +1128,41 @@ in
> [...]
> +      "sha256"
> +      "sha512"
> +      "af_alg"
> +      "algif_skcipher"
> +      "cryptd"
> +      "input_leds" # for capslock LED on most keyboards in case decryption requires password
> +    ]
> +    ++ (lib.optional (lib.versionOlder config.boot.kernelPackages.kernel.version "7.0") "aes_generic");

Since `aes` is already in the list, if https://github.com/NixOS/nixpkgs/pull/504812’s claim that `aes` suffices as an alias for `aes_generic` on all supported kernels is correct, this should be unnecessary to include.
