From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpt4all-cuda: use gcc12 for cuda (fixes build)
Date: Sat, 16 Aug 2025 07:34:52 +0000
Message-ID: <434165.rc2280295605@nixpkgs.nixlore.dev>
In-Reply-To: <434165.patch.86c95163e2fa@nixpkgs.nixlore.dev>
References: <434165@nixpkgs.nixlore.dev> <434165.patch.86c95163e2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434165#discussion_r2280295605
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
> @@ -86,6 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/nomic-ai/gpt4all/issues/3468
>      (lib.cmakeBool "LLMODEL_KOMPUTE" false)
>    ]
> +  ++ lib.optionals cudaSupport [
> +    "-DCUDA_HOST_COMPILER=${gcc12Stdenv.cc}/bin/c++"

have you tried using `cudaPackages.backendStdenv.cc` ?
