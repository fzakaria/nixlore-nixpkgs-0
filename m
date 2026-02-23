From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Mon, 23 Feb 2026 16:14:33 +0000
Message-ID: <489829.rc2841739391@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2838581722@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2838581722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2841739391
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,282 @@
> [...]
> +
> +      local so_file
> +      so_file="$(find . -name '_sherpa_onnx*.so' -not -path '*/sherpa_onnx/*' -print -quit)"
> +      if [[ -z "$so_file" ]]; then
> +        echo "ERROR: could not find _sherpa_onnx*.so for Python tests" >&2
> +        exit 1
> +      fi
> +      ln -sf "$(realpath "$so_file")" ../sherpa-onnx/python/sherpa_onnx/lib/

The path is deterministic up to the Python version suffix.
I decided to investigate what parts of the package are truly needed and in the process this part was simplified.
