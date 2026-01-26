From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bokeh-sampledata: don't use setuptools-git-versioning
Date: Mon, 26 Jan 2026 21:15:53 +0000
Message-ID: <484147.rc2729282283@nixpkgs.nixlore.dev>
In-Reply-To: <484147.rc2729262639@nixpkgs.nixlore.dev>
References: <484147@nixpkgs.nixlore.dev> <484147.rc2729262639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484147#discussion_r2729282283
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bokeh-sampledata/default.nix b/pkgs/development/python-modules/bokeh-sampledata/default.nix
> @@ -23,9 +22,14 @@ buildPythonPackage rec {
>      hash = "sha256-a4dK9bh45w8WEzaVrAfhXeOGQvqfrf33I/fUIzOWevQ=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ', "setuptools-git-versioning"' "" \
> +      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
> +  '';

OK I'm down. Let's switch to `fetchFromGitHub` while at it?
