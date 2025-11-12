From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensfm: fix build
Date: Wed, 12 Nov 2025 10:37:19 +0000
Message-ID: <457989.rc2517790629@nixpkgs.nixlore.dev>
In-Reply-To: <457989.rc2487947121@nixpkgs.nixlore.dev>
References: <457989@nixpkgs.nixlore.dev> <457989.rc2487947121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457989#discussion_r2517790629
X-GitHub-Login: SuperSandro2000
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

It is impossible to support an arbitrary range of unknown versions and if the string no longer matches there are multiple causes for that. One of them is upstream fixed this but others could be upstream changed the code but not actually fixed the problem and silently skipping this in those cases is not great.

I assume you want to have an overlay with a totally different version. In that case you probably are better off copying parts of the derivation and adding an assert to be reminded when the version upstream changes.
