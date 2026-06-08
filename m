From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:13:05 +0000
Message-ID: <525997.rc3376659491@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376659491
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  buildInputs = [ python ];

For PyO3 builds, the Python interpreter is a build-time tool used by Rust build scripts (via `PYO3_PYTHON`). To support cross compilation correctly, `python` should be in `nativeBuildInputs` (build platform), not only `buildInputs` (host platform). Move/add `python` to `nativeBuildInputs`.
