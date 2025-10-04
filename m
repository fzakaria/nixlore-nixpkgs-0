From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Python.gst-python: fixes, gst_all_1.gst-plugins-rs: disable broken test on Darwin
Date: Sat, 04 Oct 2025 18:43:05 +0000
Message-ID: <448371.rc2404128444@nixpkgs.nixlore.dev>
In-Reply-To: <448371.rc2403871377@nixpkgs.nixlore.dev>
References: <448371@nixpkgs.nixlore.dev> <448371.rc2403871377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448371#discussion_r2404128444
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -47,6 +47,13 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  # The analytics tests often timeout under load on Darwin (e.g. on Hydra), so remove them
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace testsuite/meson.build --replace-fail \

It is true when using `fetchurl` to download on-demand generated archives (such as snapshots from [GitHub](https://github.blog/open-source/git/update-on-the-future-stability-of-source-code-archives-and-hashes/)) since compression programs can produce different output on each run or when updated to newer version. In that case, there is no other option than extracting the archive and hashing the contents (e.g. using `fetchzip` or `fetchFromGitHub`).

If a static file is generated and uploaded somewhere, using `fetchurl` is fine.
