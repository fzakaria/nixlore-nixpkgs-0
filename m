From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmms: fix cmake 4 compatibility
Date: Sat, 08 Nov 2025 22:17:48 +0000
Message-ID: <459874.rc2507298990@nixpkgs.nixlore.dev>
In-Reply-To: <459874.patch.da03bcff091f@nixpkgs.nixlore.dev>
References: <459874@nixpkgs.nixlore.dev> <459874.patch.da03bcff091f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459874#discussion_r2507298990
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
> @@ -70,17 +70,28 @@ mkDerivation rec {
>      })
>    ];
>  
> -  cmakeFlags = [ "-DWANT_QT5=ON" ];
> +  prePatch = ''
> +    # Update CMake minimum required version and policies
> +    substituteInPlace CMakeLists.txt --replace 'CMAKE_MINIMUM_REQUIRED(VERSION 2.8.7)' 'CMAKE_MINIMUM_REQUIRED(VERSION 3.5)'

Can we try bumping this to 3.10 to follow the tracking recommendations?
