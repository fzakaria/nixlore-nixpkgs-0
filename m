From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensfm: fix build
Date: Mon, 17 Nov 2025 14:54:14 +0000
Message-ID: <457989.rc2534408820@nixpkgs.nixlore.dev>
In-Reply-To: <457989.rc2487947121@nixpkgs.nixlore.dev>
References: <457989@nixpkgs.nixlore.dev> <457989.rc2487947121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457989#discussion_r2534408820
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

Yes it is a gamble, just as most of Nix's assumptions are. We can make good bets and maintain Nixpkgs as a library, or we can make poor bets and micromanage a collection of packages
