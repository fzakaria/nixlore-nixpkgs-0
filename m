From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 23 Jul 2026 06:35:34 +0000
Message-ID: <498040.rc3636038555@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3636038555
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -141,6 +156,15 @@ let
> [...]
>  
> +  # grep for DEEPGEMM_UPSTREAM_TAG in the following file
> +  # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/deepgemm.cmake
> +  deepgemm = fetchFromGitHub {
> +    owner = "deepseek-ai";
> +    repo = "DeepGEMM";
> +    rev = "891d57b4db1071624b5c8fa0d1e51cb317fa709f";
> +    hash = "sha256-sQM8SFkcDJmzyvKl1nv+nkwWaHvvo7mOGyNot2oduJg=";

For visibility (since I edited it into my other comment): This needs `fetchSubmodules = true` for the CUDA build to succeed (and for the hash to match).
