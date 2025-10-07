From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] animatch: fix build with cmake 4
Date: Tue, 07 Oct 2025 19:36:28 +0000
Message-ID: <449327.rc2411698373@nixpkgs.nixlore.dev>
In-Reply-To: <449327.patch.f3868b2591b1@nixpkgs.nixlore.dev>
References: <449327@nixpkgs.nixlore.dev> <449327.patch.f3868b2591b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449327#discussion_r2411698373
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animatch/package.nix b/pkgs/by-name/an/animatch/package.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-zBV45WMAXtCpPPbDpr04K/a9UtZ4KLP9nUauBlbhrFo=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace libsuperderpy/src/3rdparty/cimgui/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 3.1)' \
> +      'cmake_minimum_required(VERSION 4.0)'

Shouldn't this be `3.10`? 4.0 seems excessively high of a requirement...
There is also a 1.0.3 tag: https://gitlab.com/HolyPangolin/animatch/-/tags/v1.0.3, though it is not marked as release. That updates the cmake min version to 3.7 (which builds for now, but will be deprecated later). Still it may make sense to do that update too, not sure.
