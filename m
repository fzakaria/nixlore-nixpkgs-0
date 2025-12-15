From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 15 Dec 2025 14:56:30 +0000
Message-ID: <469378.rc2619769550@nixpkgs.nixlore.dev>
In-Reply-To: <469378.rc2618448869@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.rc2618448869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2619769550
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -307,6 +309,16 @@ buildPythonPackage.override { inherit stdenv; } rec {
>      ./fix-cmake-cuda-toolkit.patch
>      ./nvtx3-hpp-path-fix.patch
>    ]
> +  ++ lib.optionals (rocmSupport && (lib.versionAtLeast rocmPackages.clr.version "7.0")) [

Will just be dropping the patch - had added it when testing on an earlier base that didn't have torch 2.9 yet but there's no need to add it now.

What ISA are you using when you see those segfaults with aotriton 0.10b?
