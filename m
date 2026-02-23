From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Mon, 23 Feb 2026 16:14:15 +0000
Message-ID: <489829.rc2841737880@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2838583703@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2838583703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2841737880
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,282 @@
> [...]
> +      fi
> +      ln -sf "$(realpath "$so_file")" ../sherpa-onnx/python/sherpa_onnx/lib/
> +
> +      : > ../sherpa-onnx/python/sherpa_onnx/lib/__init__.py
> +    ''}
> +
> +    ctest --output-on-failure \
> +      ${lib.optionalString pythonSupport "--exclude-regex 'test_fast_clustering_py'"}

Refactored to use `lib.cli.toCommandLineShellGNU` instead.
