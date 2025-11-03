From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.torch-audiomentations: cleanup, skip failing tests
Date: Mon, 03 Nov 2025 16:33:26 +0000
Message-ID: <457825.rc2487128210@nixpkgs.nixlore.dev>
In-Reply-To: <457825.patch.59d0e803a262@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev> <457825.patch.59d0e803a262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825#discussion_r2487128210
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
> @@ -67,13 +57,29 @@ buildPythonPackage rec {
> [...]
> +    numpy
> +    pandas
> +    pyannote-audio
> +    torch
> +    torchaudio
> +    transformers
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [

We can also do:


```suggestion
  ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
```
