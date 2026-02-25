From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Wed, 25 Feb 2026 10:34:13 +0000
Message-ID: <493887.rc2852202625@nixpkgs.nixlore.dev>
In-Reply-To: <493887.patch.dcbe848f6d98@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev> <493887.patch.dcbe848f6d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#discussion_r2852202625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
> @@ -25,18 +25,33 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +      onnx-asr
> +    ]
> +    ++ onnx-asr.optional-dependencies.cpu
> +    ++ onnx-asr.optional-dependencies.hub;
> +    zeroconf = [
> +      wyoming
> +    ]
> +    ++ wyoming.optional-dependencies.zeroconf;

That would cause nested lists.
