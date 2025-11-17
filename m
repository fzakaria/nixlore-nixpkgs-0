From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensfm: fix build
Date: Mon, 17 Nov 2025 14:09:21 +0000
Message-ID: <457989.rc2534222079@nixpkgs.nixlore.dev>
In-Reply-To: <457989.rc2487947121@nixpkgs.nixlore.dev>
References: <457989@nixpkgs.nixlore.dev> <457989.rc2487947121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457989#discussion_r2534222079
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

No, I do not need another version of the package. I need to reduce the amount of needless churn involved in Nixpkgs maintenance. For example, when we patch upstream code, and we know that sooner or later upstream is likely to apply a compatible change, our patching logic should be able to recognize the compatibility and not error out.
