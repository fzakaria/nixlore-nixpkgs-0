From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Thu, 12 Feb 2026 19:53:43 +0000
Message-ID: <489829.rc2800783785@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2800184819@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2800184819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2800783785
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

AI again(agree with it though):
#### Here's a summary of the changes and the reasoning for each dependency:

##### Replaced with nixpkgs sources (3 deps removed from cache)
| Dep | Cache version | Nixpkgs version | Mechanism |
|-----|--------------|-----------------|-----------|
| nlohmann_json | 3.12.0 | 3.12.0 | FETCHCONTENT_SOURCE_DIR_JSON → nlohmann_json.src |
| pybind11 | 3.0.0 | 3.0.1 | FETCHCONTENT_SOURCE_DIR_PYBIND11 → python3Packages.pybind11.src (only when pythonSupport) |
| googletest | 1.13.0 | 1.17.0 | FETCHCONTENT_SOURCE_DIR_GOOGLETEST → gtest.src |


##### Kept as vendored fetches

| Dep | Reason |
|-----|--------|
| eigen 3.4.0 | Nixpkgs has 3.4.1 which breaks sherpa-onnx's Eigen usage (type incompatibility in CwiseBinaryOp) |
| espeak-ng | csukuangfj fork, not interchangeable with upstream |
| piper-phonemize | csukuangfj fork, not interchangeable with upstream |
| openfst | csukuangfj fork with custom modifications |
| asio 1.24.0 | Nixpkgs has 1.36.0 — too large a version gap |
| websocketpp | Pinned to specific commit, unclear compatibility with nixpkgs 0.8.2 |
| kissfft | Not a direct dep — bundled inside kaldi-native-fbank |
| kaldi-native-fbank, simple-sentencepiece, kaldifst, kaldi-decoder, cargs, hclust-cpp | Not packaged in nixpkgs |
