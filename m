From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchaudio: skip the most time-consuming tests
Date: Tue, 07 Jul 2026 09:14:54 +0000
Message-ID: <536703.rc3535096159@nixpkgs.nixlore.dev>
In-Reply-To: <536703.rc3514469026@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev> <536703.rc3514469026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703#discussion_r3535096159
X-GitHub-Login: GaetanLepage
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

Probably, but this does not sound like a blatant packaging issue, does it?
