From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 14:17:40 +0000
Message-ID: <525997.rc3373903920@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373903920
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      --frozen
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    site="$out/lib/${python.libPrefix}/site-packages"
> +    mkdir -p "$site/prototext_codec_lib"

`pytestCheckHook` executes tests during `checkPhase` (pre-install), but the compiled extension is only placed into `site-packages` during `installPhase`. Tests in `prototext-pyo3/tests/` that import `prototext_codec_lib` will likely fail. Prefer running pytest as an install check (move to `installCheckPhase` with an install-check pytest hook), or copy/symlink the built `.so` into the Python package directory before tests run.
