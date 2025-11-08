From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmms: fix cmake 4 compatibility
Date: Sat, 08 Nov 2025 22:30:30 +0000
Message-ID: <459874.rc2507322993@nixpkgs.nixlore.dev>
In-Reply-To: <459874.rc2507298990@nixpkgs.nixlore.dev>
References: <459874@nixpkgs.nixlore.dev> <459874.rc2507298990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459874#discussion_r2507322993
X-GitHub-Login: hatch01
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

Yeah, I tried this; it also works. I commit to this!
