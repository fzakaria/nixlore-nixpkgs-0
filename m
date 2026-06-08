From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:13:06 +0000
Message-ID: <525997.rc3376659521@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376659521
X-GitHub-Login: copilot-pull-request-reviewer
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

Same cross-compilation concern as other PyO3 packages: `python` is required at build time to satisfy `PYO3_PYTHON` and Rust build-script detection, so it should be included in `nativeBuildInputs` rather than relying on it being available only via other dependency sets.
