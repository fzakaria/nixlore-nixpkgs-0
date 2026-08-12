From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix cuda build
Date: Wed, 12 Aug 2026 12:35:30 +0000
Message-ID: <547077.rc3766432515@nixpkgs.nixlore.dev>
In-Reply-To: <547077.patch.8dd979fe72c8@nixpkgs.nixlore.dev>
References: <547077@nixpkgs.nixlore.dev> <547077.patch.8dd979fe72c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547077#discussion_r3766432515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -131,6 +131,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      # https://github.com/microsoft/onnxruntime/issues/9155
>      # Patch adapted from https://gitlab.alpinelinux.org/alpine/aports/-/raw/462dfe0eb4b66948fe48de44545cc22bb64fdf9f/community/onnxruntime/0001-Remove-MATH_NO_EXCEPT-macro.patch
>      ./remove-MATH_NO_EXCEPT-macro.patch
> +  ]
> +  ++ lib.optionals cudaSupport [

That patch should have been unconditional to quickly notice when it no longer applies
