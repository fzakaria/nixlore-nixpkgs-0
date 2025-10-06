From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oneDNN_2: reintroduce and unbreak, rocmPackages.migraphx: use oneDNN_2
Date: Mon, 06 Oct 2025 15:41:21 +0000
Message-ID: <448964.rc2407093265@nixpkgs.nixlore.dev>
In-Reply-To: <448964.patch.1fd4322e64b9@nixpkgs.nixlore.dev>
References: <448964@nixpkgs.nixlore.dev> <448964.patch.1fd4322e64b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448964#discussion_r2407093265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/migraphx/default.nix b/pkgs/development/rocm-modules/6/migraphx/default.nix
> @@ -53,15 +53,22 @@ let
>        ]
>      )
>    );
> -  oneDNN' = oneDNN.overrideAttrs rec {
> +  # TODO(@LunNova): stop overriding here once oneDNN 3 is supported
> +  # Upstream issue: https://github.com/ROCm/AMDMIGraphX/issues/4351
> +  oneDNN' = oneDNN.overrideAttrs (old: rec {

In light of https://github.com/NixOS/nixpkgs/pull/421201, we should probably introduce a package `oneDNN_2`.
