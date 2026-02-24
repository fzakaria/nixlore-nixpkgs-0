From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Tue, 24 Feb 2026 09:06:43 +0000
Message-ID: <489829.rc2845490931@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2841923564@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2841923564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2845490931
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +        // lib.optionalAttrs pythonSupport {
> +          exclude-regex = "test_fast_clustering_py";
> +        }
> +      );
> +    in
> +    ''
> +      runHook preCheck
> +      ctest ${ctestArgs}

it seems like adding `python3Packages.soundfile` to `nativeCheckInputs` made the test pass and exclude-regex is no longer needed at the moment.
