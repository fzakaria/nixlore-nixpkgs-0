From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Thu, 12 Feb 2026 19:58:45 +0000
Message-ID: <489829.rc2800803789@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2800184819@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2800184819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2800803789
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,303 @@
> [...]
> +
> +let
> +  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
> +
> +  # Pre-fetched dependencies for cmake FetchContent.
> +  # These are copied into the source tree so cmake finds them locally
> +  # instead of trying to download them (which fails in the sandbox).
> +  cache = [

I also tried to make AI package `kaldi-native-fbank, simple-sentencepiece, kaldifst, kaldi-decoder, cargs, hclust-cpp` as separate nixpkgs packages but even with AI making 6 different high quality packages without fully understanding them is too much(I can't guarantee they will be as good as if I tried to package them myself). And after actually checking out what they are it seems like at the moment it's better to just vendor them in `sherpa-onnx`.
