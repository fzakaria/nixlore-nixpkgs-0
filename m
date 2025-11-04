From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensfm: fix build
Date: Tue, 04 Nov 2025 14:08:21 +0000
Message-ID: <457989.rc2490669101@nixpkgs.nixlore.dev>
In-Reply-To: <457989.rc2487947121@nixpkgs.nixlore.dev>
References: <457989@nixpkgs.nixlore.dev> <457989.rc2487947121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457989#discussion_r2490669101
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

The patch not applying cleanly will mean upstream has changed the line in a potentially incompatible way.
The patch applied cleanly means upstream hasn't changed.
The patch getting skipped silently (w/o interrupting the build) would mean the line has changed in a provably (trivially, i.e. to `3.10` and only to `3.10`) compatible way, so the patching is no-op and there's no reason to error out.
A regex/wildcard-based `postPatch` is compatible with the widest range of out-of-tree overrides and upstream changes.
The `--replace-fail` is only compatible with the unpatched `src`

Sorry for too many words
