From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Wed, 17 Sep 2025 08:03:16 +0000
Message-ID: <441043.rc2354671389@nixpkgs.nixlore.dev>
In-Reply-To: <441043.rc2353044319@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev> <441043.rc2353044319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#discussion_r2354671389
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/test-build-and-run-ssl.nix b/pkgs/by-name/ob/objfw/test-build-and-run-ssl.nix
> @@ -0,0 +1,52 @@
> [...]
> +    clang -o testbinary \
> +            -x objective-c -Xclang \
> +            -fobjc-runtime=objfw \
> +            -funwind-tables \
> +            -fconstant-string-class=OFConstantString \
> +            -Xclang -fno-constant-cfstrings \
> +            helloworld.m \
> +            -lobjfw -lobjfwrt

I think `objfw-compile` has an issue with the nixos paths, I'll take a look at some point to see if it is easily patchable, but `objfw-config` works on linux, so I've swapped to that

Thanks for the help! Evaluation times for macOS are a bit slow atm, so i'll see next if it has worked . . .
