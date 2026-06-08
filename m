From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 13:54:26 +0000
Message-ID: <525997.rc3373733910@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373733910
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  env.PYO3_PYTHON = python.interpreter;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    cargo build --release --lib -p fdp_scan_extension \
> +      --offline \
> +      --frozen

Similar to `prototext-codec`, the built Cargo package (`-p fdp_scan_extension`) doesn’t clearly correspond to the installed artifact name (`libfdp_scan_lib.*`). If the crate/package naming doesn’t map to that output, this will fail at install time. Please verify the produced filename from the selected package and update either the `-p` target or the `cp target/release/...` path accordingly.
