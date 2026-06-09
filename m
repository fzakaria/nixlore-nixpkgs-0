From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:36:18 +0000
Message-ID: <525997.rc3378155740@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378155740
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    cargo build --release --lib -p fdp_scan_lib \
> +      --offline \
> +      --frozen
> +    runHook postBuild
> +  '';

With a manual build/install, the extension module only gets placed into site-packages during installPhase, but pytestCheckHook runs in the checkPhase (before install). As written, tests that import `fdp_scan_lib` are likely to fail because the built `.so` isn’t on `PYTHONPATH` yet. Fix by either (1) making the built extension importable during checkPhase (e.g., symlink/copy the built artifact into the package directory and set PYTHONPATH in preCheck), or (2) moving pytest execution to an installCheckPhase (doCheck = false; doInstallCheck = true; run pytest with PYTHONPATH pointing at $out/${python.sitePackages}).
