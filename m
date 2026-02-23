From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Mon, 23 Feb 2026 16:14:38 +0000
Message-ID: <489829.rc2841739864@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2838592528@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2838592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2841739864
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,282 @@
> [...]
> +  # native extension must be placed in a `lib/` subdirectory.
> +  postInstall = lib.optionalString pythonSupport ''
> +    local site="$python/${python3Packages.python.sitePackages}"
> +    mkdir -p "$site/sherpa_onnx/lib"
> +
> +    cp -r $src/sherpa-onnx/python/sherpa_onnx/*.py "$site/sherpa_onnx/"
> +    mv $out/lib/_sherpa_onnx*.so "$site/sherpa_onnx/lib/"
> +    touch "$site/sherpa_onnx/lib/__init__.py"

Yes, there is no `__init__.py` in the lib sub-package otherwise.
Though it seems like it isn't really needed in new python versions, removed.
