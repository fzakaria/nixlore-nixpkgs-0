From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 06 Oct 2025 15:16:29 +0000
Message-ID: <439308.rc2406942979@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2314574841@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2314574841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2406942979
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +    # libxml2 2.14.[0-4] breaks daemon
> +    libxml2_13
> +  ];
> +
> +  vendorHash = "sha256-GREoxjXqb28nabNvvcGjQA1rG4h9e/gINqEPY4++6Oo=";
> +
> +  modPostBuild = ''
> +    patch -p0 < ${./gokogiri-xpath-expression.patch}

According to the [buildGoModule documentation](https://github.com/NixOS/nixpkgs/blob/d3baaf296366efdea6737124f05b65d1cf25fa7c/doc/languages-frameworks/go.section.md#modpostbuild-var-go-modpostbuild), `modPostBuild` would run after downloading the vendor deps and before computing the vendor hash, thereby making it the ideal place for patching a downloaded vendor file. Also according to the [stdenv.mkDerivation documentation](https://github.com/NixOS/nixpkgs/blob/d3baaf296366efdea6737124f05b65d1cf25fa7c/doc/stdenv/stdenv.chapter.md#phases-var-stdenv-phases), `patches` apply to the unpacked source only (which in this case does not contain the downloaded vendor deps). Hence, I resolve.
