From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 14:17:39 +0000
Message-ID: <525997.rc3373903801@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373903801
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    # Rust produces lib<name>.so on Linux and lib<name>.dylib on macOS.
> +    # Python extension modules always use the .so suffix even on macOS.
> +    local libext="${lib.optionalString stdenv.hostPlatform.isDarwin "dylib"}"
> +    libext="''${libext:-so}"
> +
> +    cp "target/release/libfdp_scan_lib.$libext" \
> +       "$site/fdp_scan_lib/fdp_scan_lib.so"

`pytestCheckHook` runs in `checkPhase` (before `installPhase`), but the extension module is only copied into `site-packages` during `installPhase`. This likely makes tests under `fdp-scan-pyo3/tests/` unable to import `fdp_scan_lib`. Consider switching to an install-time test hook (e.g., run tests in `installCheckPhase` via an install-check pytest hook), or stage the built `.so` into the importable package location before running tests.
