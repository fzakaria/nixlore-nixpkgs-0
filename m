From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Wed, 11 Nov 2026 17:50:00 +0000
Message-ID: <584909.rc4541358839@nixpkgs.nixlore.dev>
In-Reply-To: <584909.rc4541297160@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev> <584909.rc4541297160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#discussion_r4541358839
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
> @@ -54,12 +60,33 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    "test_macho_metadata_exposes_filetype"
> +
> +    # The test expects Apple's `strip`, whereas in Nixpkgs it's `llvm-strip`,
> +    # so the results differ and it fails
> +    "test_universal_binary_attributes_properties_per_slice"
>    ];
>  
> -  passthru.tests = { inherit (nixosTests) blint; };

the `passthru.tests.blint-test` is the same test materially - it just doesn't need to be ran inside of a VM (resource intensive). It can be replaced with `runCommand` as its just scanning some files (in this case, src) and outputting some json.
