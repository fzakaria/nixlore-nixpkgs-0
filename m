From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchaudio: skip the most time-consuming tests
Date: Thu, 02 Jul 2026 16:01:47 +0000
Message-ID: <536703.rc3514469026@nixpkgs.nixlore.dev>
In-Reply-To: <536703.patch.84c0cfaf3aa4@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev> <536703.patch.84c0cfaf3aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703#discussion_r3514469026
X-GitHub-Login: SuperSandro2000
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

That probably means it is broken and that it won't work 😅
