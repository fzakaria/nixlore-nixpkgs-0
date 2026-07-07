From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchaudio: skip the most time-consuming tests
Date: Tue, 07 Jul 2026 16:34:22 +0000
Message-ID: <536703.rc3538125745@nixpkgs.nixlore.dev>
In-Reply-To: <536703.rc3514469026@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev> <536703.rc3514469026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703#discussion_r3538125745
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -237,6 +238,14 @@ pythonPackages.buildPythonApplication rec {
>      "tests/providers/airplay/test_player.py::test_start_pairing__pin_decision"
>    ];
>  
> +  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +    # RuntimeError: failed to initialize QNNPACK

[QNNPACK](https://github.com/pytorch/qnnpack) was archived October 1, 2020.

How about setting `env.USE_QNNPACK=0` and `env.USE_PYTORCH_QNNPACK=0`? (See https://forums.developer.nvidia.com/t/use-qnnpack-0-and-use-pytorch-qnnpack-0/277814 and others)
