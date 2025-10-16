From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnake: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 20:44:55 +0000
Message-ID: <452717.rc2437424701@nixpkgs.nixlore.dev>
In-Reply-To: <452717.patch.4d4cf8fa3c92@nixpkgs.nixlore.dev>
References: <452717@nixpkgs.nixlore.dev> <452717.patch.4d4cf8fa3c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452717#discussion_r2437424701
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnake/package.nix b/pkgs/by-name/ms/msnake/package.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-5q3yT7amPF+SSvO6/eUU7IiK0k6f3nme9YYBUobSuuo=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      "cmake_minimum_required(VERSION 2.8.4)" \
> +      "cmake_minimum_required(VERSION 3.5)"

Can you consider bumping this to cmake 3.5 instead? This is recommended within the tracking pr
