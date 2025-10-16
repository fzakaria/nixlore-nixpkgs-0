From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lugaru: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 20:00:32 +0000
Message-ID: <452681.rc2437321359@nixpkgs.nixlore.dev>
In-Reply-To: <452681.patch.a42fe9feb3c4@nixpkgs.nixlore.dev>
References: <452681@nixpkgs.nixlore.dev> <452681.patch.a42fe9feb3c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452681#discussion_r2437321359
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lugaru/package.nix b/pkgs/by-name/lu/lugaru/package.nix
> @@ -52,6 +52,14 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [ "-DSYSTEM_INSTALL=ON" ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      "cmake_minimum_required(VERSION 3.0)" \
> +      "cmake_minimum_required(VERSION 3.5)" \

Would it be possible to bump up to 3.10, while it nice to get it working with cmake 3.5, it mean this might fail again in not so long. This is what is recommended in the tracking pr
