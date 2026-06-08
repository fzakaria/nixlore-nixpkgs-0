From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:29:09 +0000
Message-ID: <525997.rc3376721200@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376659521@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376659521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376721200
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  env.PYO3_PYTHON = python.interpreter;

Fixed. Added python to nativeBuildInputs in both prototext-codec and fdp-scan so the build-platform interpreter is available for PyO3 Rust build scripts during cross-compilation. It remains in buildInputs as well for linking against libpython.
