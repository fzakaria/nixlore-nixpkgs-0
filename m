From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Tue, 24 Feb 2026 17:55:46 +0000
Message-ID: <489829.rc2848721837@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2841902335@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2841902335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2848721837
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

Not supported by nixpkgs?
Ok, but what about partially opting **OUT** of cudaSupport?
Don't know of reasons why that would be necessary, but they could exist even if uncommon.

The whole point of Nix apart from reproducibility and declarativity is that you can install multiple versions of packages and basically do whatever you want.
I can have onnxruntime built with global cudaSupport enabled that will be used as an input in Firefox and all other packages, and I can simultaneously have a different onnxruntime built without cudaSupport that will be passed via a manual override to some other package like for example sherpa-onnx. All at the same time.

There are two choices and here is what they mean:
- keep `cudaSupport ? onnxruntime.cudaSupport,` and have a package that automatically adjusts `(lib.cmakeBool "SHERPA_ONNX_ENABLE_GPU" cudaSupport)` depending on what onnxruntime variant was passed in.
- change it to `cudaSupport ? config.cudaSupport,` and make it so that the user that overrides inputs has to chage cudaSupport in this package manually to the same value as the onnxruntime that they provide.

If we don't consider user overrides at all it still doesn't seem to me like a big difference to have `onnxruntime.cudaSupport` because it's essentially an alias for the same old `cudaSupport ? config.cudaSupport,` that is defined in the `onnxruntime` package.

But if it has to be `config.cudaSupport` I won't fight for `onnxruntime.cudaSupport` too much, it's just something that was done in the PR for this package that I based my PR on and now I came to understand why they did it.
