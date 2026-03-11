From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: remove uv.lock, use nixpkgs versions of python deps
Date: Wed, 11 Mar 2026 11:24:11 +0000
Message-ID: <498788.rc2917725953@nixpkgs.nixlore.dev>
In-Reply-To: <498788.patch.a4c9de5c1437@nixpkgs.nixlore.dev>
References: <498788@nixpkgs.nixlore.dev> <498788.patch.a4c9de5c1437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498788#discussion_r2917725953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -204,26 +238,27 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    uv export --project pylib | strip_versions > requirements.txt
>      uv pip install --prefix ./out/pyenv -r requirements.txt
>  
> -    # anki's build tooling expects python in there too
> +    # anki's build tooling expects python and protoc-gen-mypy in pyenv
> +    mkdir -p ./out/pyenv/bin
>      ln -sf $PYTHON_BINARY ./out/pyenv/bin/python
> +    ln -sf ${python3Packages.mypy-protobuf}/bin/protoc-gen-mypy ./out/pyenv/bin/protoc-gen-mypy

Use `lib.getExe`
