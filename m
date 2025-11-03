From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensfm: fix build
Date: Mon, 03 Nov 2025 21:49:59 +0000
Message-ID: <457989.rc2487947121@nixpkgs.nixlore.dev>
In-Reply-To: <457989.patch.38bae9be0005@nixpkgs.nixlore.dev>
References: <457989@nixpkgs.nixlore.dev> <457989.patch.38bae9be0005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457989#discussion_r2487947121
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -57,6 +57,9 @@ buildPythonPackage rec {
>    ];
>  
>    postPatch = ''
> +    substituteInPlace opensfm/src/CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"

I know it's objectionable, but I'd sort of rather see a regex instead of `3.0`, or at least a `.patch` so that the build only fails if the version cannot be relaxed cleanly
