From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Fri, 29 Aug 2025 23:28:50 +0000
Message-ID: <431973.rc2311659733@nixpkgs.nixlore.dev>
In-Reply-To: <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev> <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#discussion_r2311659733
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -302,11 +309,24 @@ buildPythonPackage rec {
> [...]
> +  # ModuleNotFoundError: No module named 'typing_extensions'
> +  + ''
> +    substituteInPlace torch/CMakeLists.txt \
> +      --replace-fail \
> +        "-E env PYTHONPATH" \
> +        "-E env UNUSED_PYTHONPATH"
> +  ''
> +  + ''

Let's fetch https://github.com/pytorch/pytorch/commit/231c72240d80091f099c95e326d3600cba866eee
