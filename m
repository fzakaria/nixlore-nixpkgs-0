From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Fri, 26 Dec 2025 17:45:21 +0000
Message-ID: <469378.rc2648497348@nixpkgs.nixlore.dev>
In-Reply-To: <469378.rc2618448869@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.rc2618448869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2648497348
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

If you're able to test the current state of this PR's torchWithRocm+aotriton0.10 without other python overlays I'd appreciate it!
