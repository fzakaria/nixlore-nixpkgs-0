From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspcwebgw: replace async-timeout with asyncio.timeout
Date: Sat, 15 Nov 2025 07:13:28 +0000
Message-ID: <461836.rc2529665936@nixpkgs.nixlore.dev>
In-Reply-To: <461836.patch.553ed1e92954@nixpkgs.nixlore.dev>
References: <461836@nixpkgs.nixlore.dev> <461836.patch.553ed1e92954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461836#discussion_r2529665936
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspcwebgw/default.nix b/pkgs/development/python-modules/pyspcwebgw/default.nix
> @@ -25,9 +23,18 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # https://github.com/pyspcwebgw/pyspcwebgw/pull/27
> +    (fetchpatch {
> +      name = "replace-async-timeout-with-asyncio.timeout.patch";
> +      url = "https://github.com/pyspcwebgw/pyspcwebgw/commit/22cacc8db53cf2a244c30c0e62a0dad90fbcb00b.patch";
> +      hash = "sha256-Og0imZts49jwjbz7Yp41UIzwU/lVjKVc/Tp4+vNz32U=";
> +    })
> +  ];

Do you think it would be better to perhaps [vendor the patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches)? upstream looks a bit dead so I don't think this will be merged any time soon.
