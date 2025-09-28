From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 28 Sep 2025 02:18:48 +0000
Message-ID: <446807.rc2384434871@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2384434871
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minijail-tools/package.nix b/pkgs/by-name/mi/minijail-tools/package.nix
> @@ -28,7 +27,7 @@ buildPythonApplication {
>      make libconstants.gen.c libsyscalls.gen.c
>      ${targetClang}/bin/${targetClang.targetPrefix}cc -S -emit-llvm \
>          libconstants.gen.c libsyscalls.gen.c
> -    ${python.pythonOnBuildForHost.interpreter} tools/generate_constants_json.py \
> +    ${python3.pythonOnBuildForHost.interpreter} tools/generate_constants_json.py \

The correct thing to do for this would to pull in `pkgsBuildHost.python.interpreter` though I'm not sure how runtime deps are calculated for things embedded in bash strings.
