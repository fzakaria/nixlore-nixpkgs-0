From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aerosandbox: fix fetch and NeuralFoil integration
Date: Fri, 06 Nov 2026 19:00:06 +0000
Message-ID: <581453.rc4496426027@nixpkgs.nixlore.dev>
In-Reply-To: <581453.patch.c396de0dacb0@nixpkgs.nixlore.dev>
References: <581453@nixpkgs.nixlore.dev> <581453.patch.c396de0dacb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581453#discussion_r4496426027
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neuralfoil/default.nix b/pkgs/development/python-modules/neuralfoil/default.nix
> @@ -1,39 +1,41 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "peterdsharpe";
> -    repo = "NeuralFoil";
> -    rev = "46cda4041134d1b1794d3a81761d8d3e63f20855";
> -    hash = "sha256-kbPHPJh8xcIdPYIiaxwYqpfcnYzzDD6F0tG3flR0j3M=";
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-mELkbPtOVQ7t0GX7gnPUv9OzDTZIBUEHsnQJQDjA7S8=";

Is there a reason for changing the source? Generally using the repository is preferred
