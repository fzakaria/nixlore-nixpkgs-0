From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:55:07 +0000
Message-ID: <525997.rc3378227070@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3378155798@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3378155798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378227070
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    site="$out/${python.sitePackages}"
> +    mkdir -p "$site/prototext_codec_lib"
> +
> +    cp "target/release/libprototext_codec_lib${stdenv.hostPlatform.extensions.sharedLibrary}" \
> +       "$site/prototext_codec_lib/prototext_codec_lib.so"

`python.extensionSuffix` does not exist as a nixpkgs attribute. PyO3 modules installed inside a package directory don't require ABI tags in their filename — Python's import system resolves them by module name within the package. The destination `.so` name is correct as-is.
