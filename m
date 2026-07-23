From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 23 Jul 2026 06:35:43 +0000
Message-ID: <498040.rc3636039179@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3636039179
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -169,13 +193,22 @@ let
> [...]
>  
> +  # grep for GIT_TAG in the following file
> +  # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/fmha_sm100.cmake
> +  fmha-sm100 = fetchFromGitHub {
> +    owner = "vllm-project";
> +    repo = "MSA";
> +    rev = "fee783153f3efe57e3e933c5cb7e267a7cebcfb5";
> +    hash = "sha256-4yNoYnGK0eElgI01d+n0Hy54oVZLmETVRwnj2Q1/dEY=";

For visibility (since I edited it into my other comment): This also needs `fetchSubmodules = true` for the CUDA build to succeed (and for the hash to match).
