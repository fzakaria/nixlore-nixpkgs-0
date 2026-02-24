From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Tue, 24 Feb 2026 07:22:54 +0000
Message-ID: <489829.rc2845023129@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2841902335@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2841902335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2845023129
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +  alsa-lib,
> +  eigen,
> +  gtest,
> +  nlohmann_json,
> +  onnxruntime,
> +
> +  # optional features
> +  cudaSupport ? onnxruntime.cudaSupport,

Because it seems like cudaSupport wholly depends on whether onnxruntime was built with cuda.

Seems more correct than `config.cudaSupport` in this particular case as `onnxruntime.cudaSupport` would turn gpu support off even if `config.cudaSupport` is `true` but the `onnxruntime` package was overridden with a version that has `cudaSupport = false;`.
