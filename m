From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: fixed pybind11 dependency
Date: Sun, 25 Oct 2026 15:12:25 +0000
Message-ID: <576186.rc4371299730@nixpkgs.nixlore.dev>
In-Reply-To: <576186.patch.969a35eb7382@nixpkgs.nixlore.dev>
References: <576186@nixpkgs.nixlore.dev> <576186.patch.969a35eb7382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186#discussion_r4371299730
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -36,11 +36,15 @@ let
>      getLib
>      ;
>  
> +  # pybind11 3.1.0 runs precall hooks before argument conversion, so OpenVINO's
> +  # conditional_keep_alive fires for rejected overloads and breaks the ov.Tensor
> +  # bindings. Remove this pin as soon as
> +  # https://github.com/pybind/pybind11/pull/6183 is released.

Put the comment near the relevant package!
