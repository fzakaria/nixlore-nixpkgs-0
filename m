From: "Midar" <Midar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Tue, 16 Sep 2025 16:25:57 +0000
Message-ID: <441043.rc2353044319@nixpkgs.nixlore.dev>
In-Reply-To: <441043@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#discussion_r2353044319
X-GitHub-Login: Midar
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

This is not gonna work on macOS. You'll need to use the output from `objfw-config`. Or, even easier, you could just use `objfw-compile -o testbinary helloworld.m`.
