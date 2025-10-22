From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudcompare: fix build with cmake 4
Date: Wed, 22 Oct 2025 22:52:36 +0000
Message-ID: <454578.rc2453525072@nixpkgs.nixlore.dev>
In-Reply-To: <454578.rc2452796769@nixpkgs.nixlore.dev>
References: <454578@nixpkgs.nixlore.dev> <454578.rc2452796769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454578#discussion_r2453525072
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
> @@ -91,6 +91,7 @@ stdenv.mkDerivation rec {
>      "-DPLUGIN_STANDARD_QRANSAC_SD=OFF" # not compatible with GPL, broken on non-x86
>      "-DPLUGIN_STANDARD_QSRA=ON"
>      "-DPLUGIN_STANDARD_QCLOUDLAYERS=ON"
> +    (lib.strings.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")

Yes
