From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant: disable another test on aarch64-linux
Date: Mon, 24 Aug 2026 23:19:29 +0000
Message-ID: <555902.rc3848247458@nixpkgs.nixlore.dev>
In-Reply-To: <555902.patch.973ab186477b@nixpkgs.nixlore.dev>
References: <555902@nixpkgs.nixlore.dev> <555902.patch.973ab186477b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555902#discussion_r3848247458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -241,6 +241,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>    disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
>      # RuntimeError: failed to initialize QNNPACK
>      "test_beat_detection"
> +    "test_digital_silence_yields_finite_spectral_centroid"
>      "test_extended_analysis_fields"
>      "test_finalize_returns_audio_analysis_data"
>      "test_finalize_returns_none_on_early_exit"

They are all from tests/providers/smart_fades/test_provider.py, just block the entire file.
