From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apache-beam: 2.66.0 -> 2.67.0
Date: Thu, 28 Aug 2025 02:24:55 +0000
Message-ID: <437683.rc2305973247@nixpkgs.nixlore.dev>
In-Reply-To: <437683.patch.628c4052dbce@nixpkgs.nixlore.dev>
References: <437683@nixpkgs.nixlore.dev> <437683.patch.628c4052dbce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437683#discussion_r2305973247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
> @@ -62,16 +63,31 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "distlib==0.3.7" "distlib" \
> +      --replace-fail "yapf==0.43.0" "yapf" \
> +      --replace-fail "grpcio-tools==1.62.1" "grpcio-tools" \
> +      --replace-fail "grpcio-tools==1.71.0" "grpcio-tools" \
> +      --replace-fail "mypy-protobuf==3.5.0" "mypy-protobuf" \

Does
```suggestion
      --replace-fail "==" ">=" \
```
work?
