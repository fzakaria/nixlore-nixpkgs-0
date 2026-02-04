From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:26:22 +0000
Message-ID: <487045.rc2766044924@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2766015849@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2766015849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766044924
X-GitHub-Login: Trivaris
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

This is true, I apparently forgot to remove the ones using `placeholder "out"`
