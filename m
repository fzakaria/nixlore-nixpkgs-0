From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aws-*: Update
Date: Sat, 26 Jul 2025 11:16:28 +0000
Message-ID: <428410.rc2232849163@nixpkgs.nixlore.dev>
In-Reply-To: <428410.patch.8e437d789975@nixpkgs.nixlore.dev>
References: <428410@nixpkgs.nixlore.dev> <428410.patch.8e437d789975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428410#discussion_r2232849163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-crt-cpp/package.nix b/pkgs/by-name/aw/aws-crt-cpp/package.nix
> @@ -31,17 +31,13 @@ stdenv.mkDerivation rec {
> [...]
> -    # https://github.com/awslabs/aws-crt-cpp/pull/325
> -    ./0001-build-Make-includedir-properly-overrideable.patch
> -  ];
> -
>    postPatch = ''
> -    substituteInPlace CMakeLists.txt --replace '-Werror' ""
> +    substituteInPlace CMakeLists.txt \
> +      --replace "$<INSTALL_INTERFACE:include>" "$<INSTALL_INTERFACE:$dev/include>" \

Shouldn't this be --replace-fail?
