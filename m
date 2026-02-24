From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Tue, 24 Feb 2026 00:21:13 +0000
Message-ID: <489829.rc2843766243@nixpkgs.nixlore.dev>
In-Reply-To: <489829.patch.9063a6744378@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.patch.9063a6744378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2843766243
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +  gtest,
> +  nlohmann_json,
> +  onnxruntime,
> +
> +  # optional features
> +  cudaSupport ? onnxruntime.cudaSupport,
> +  websocketSupport ? true,
> +  pythonSupport ? false,

What's the harm of enabling this by default? It should save us one sherpa-onnx build, since we can reuse the cpp build for the python package.
