From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.torch-audiomentations: cleanup, skip failing tests
Date: Mon, 03 Nov 2025 16:42:25 +0000
Message-ID: <457825.rc2487157314@nixpkgs.nixlore.dev>
In-Reply-To: <457825.patch.d75c5917ad87@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev> <457825.patch.d75c5917ad87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825#discussion_r2487157314
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyannote-audio/default.nix b/pkgs/development/python-modules/pyannote-audio/default.nix
> @@ -90,11 +98,44 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs = [
> +    papermill
> +    pytestCheckHook
> +  ];
> +
> +  preCheck = ''
> +    $out/bin/pyannote-audio --help
> +  '';

Is it necessary to do this?
