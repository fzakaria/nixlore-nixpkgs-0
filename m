From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 15 Dec 2025 08:39:12 +0000
Message-ID: <469378.rc2618479756@nixpkgs.nixlore.dev>
In-Reply-To: <469378.rc2618448869@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.rc2618448869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2618479756
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -307,6 +309,16 @@ buildPythonPackage.override { inherit stdenv; } rec {
>      ./fix-cmake-cuda-toolkit.patch
>      ./nvtx3-hpp-path-fix.patch
>    ]
> +  ++ lib.optionals (rocmSupport && (lib.versionAtLeast rocmPackages.clr.version "7.0")) [

I also had to update libaotriton to 0.11b in order to get it to work, with 0.10b I got segfaults when using pytorch. I don't understand much of all this so that could well be due to my misunderstanding.

FWIW, to get libaotriton 0.11b to build, I had to add this:
```
                  env = oldAttrs.env // {
                    AOTRITON_CI_SUPPLIED_SHA1 = "0000000000000000000000000000000000000000";
                  };
```
to resolve a build error 'write_image_signature.py: error: the following arguments are required: output_file `
