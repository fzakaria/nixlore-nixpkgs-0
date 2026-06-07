From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Sun, 07 Jun 2026 21:29:54 +0000
Message-ID: <529095.rc3370117026@nixpkgs.nixlore.dev>
In-Reply-To: <529095.rc3370107902@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev> <529095.rc3370107902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#discussion_r3370117026
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
> @@ -29,25 +33,58 @@ buildGoModule (
> [...]
> +    ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export HOME=$(mktemp -d)
> +
> +      tinygo build \

> TinyGo brings the [Go programming language](https://golang.org/) to embedded systems and to the modern web by creating a new compiler based on [LLVM](https://llvm.org/).
> You can compile and run TinyGo programs on over 150 different microcontroller boards from maker boards such as the [BBC micro:bit](https://www.microbit.co.uk/) and the [Arduino Uno](https://store.arduino.cc/usa/arduino-uno-rev3/), to industrial processors from [Nordic Semiconductor](https://www.nordicsemi.com/) and [ST Microelectronics](https://www.st.com/).

For example this doesn’t fit any other navidrome use case and navidrome isn’t built here or in its own repo with tinygo. Why should we use a different toolchain that lags in compatibility behind mainstream go that should yield the same functionality but smaller binary size?
