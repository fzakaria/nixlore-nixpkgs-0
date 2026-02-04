From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:05 +0000
Message-ID: <487045.rc2766015849@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015849
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix
> @@ -0,0 +1,132 @@
> [...]
> +    "-DFETCHCONTENT_SOURCE_DIR_RE2=${placeholder "out"}/../deps/re2"
> +  ];
> +
> +  preConfigure = ''
> +    cmakeFlagsArray+=(
> +      "-DFETCHCONTENT_SOURCE_DIR_ABSEIL=$(pwd)/deps/abseil"
> +      "-DFETCHCONTENT_SOURCE_DIR_RE2=$(pwd)/deps/re2"
> +    )

The preConfigure section modifies cmakeFlagsArray after it's already set in cmakeFlags. However, the flags set in preConfigure (lines 51-52) appear to override the values set in cmakeFlags (lines 45-46) for FETCHCONTENT_SOURCE_DIR_ABSEIL and FETCHCONTENT_SOURCE_DIR_RE2. The cmakeFlags values use placeholder which won't work correctly, while the preConfigure values use $(pwd) which is correct. Consider removing the duplicate flags from cmakeFlags (lines 45-46) to avoid confusion.
