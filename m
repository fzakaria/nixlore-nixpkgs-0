From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Sat, 04 Jul 2026 11:07:40 +0000
Message-ID: <535046.rc3523041513@nixpkgs.nixlore.dev>
In-Reply-To: <535046.patch.a74832c7732d@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev> <535046.patch.a74832c7732d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#discussion_r3523041513
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -113,11 +111,21 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
> [...]
>      sentencepiece
>      unidecode
> +    librosa
> +    requests
> +    soundfile
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    fairseq

`fairseq` has been marked broken for over a year: https://github.com/NixOS/nixpkgs/commit/d7fe3f7d7f590ebeca305830c4f62258612a7a83

We even set an envvar about it in the same package:

https://github.com/NixOS/nixpkgs/blob/d0d0c04ac147039a3a38b0e0558b557156d09a0d/pkgs/development/python-modules/torchaudio/default.nix#L71-L72

So `torchaudio` now no longer builds, due to pulling in a broken package. It has been absent from the posted linux `nixpkgs-review` results, so that prolly should've been noticed.

And if you allow broken packages (like `nixpkgs-review` does when determining rebuilds without fetching PR CI results), this is now an infrec, because `torchaudio` -> `fairseq` -> `torchaudio`.

https://github.com/NixOS/nixpkgs/blob/76691542c6a2a867de9c8b7cf1fafbb5799fd1dc/pkgs/development/python-modules/torchaudio/default.nix#L105-L119
https://github.com/NixOS/nixpkgs/blob/bccb647600c1d0b8c270e851f75cf6e76af66fbb/pkgs/development/python-modules/fairseq/default.nix#L62-L72
