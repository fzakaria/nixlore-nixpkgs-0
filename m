From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Mon, 23 Mar 2026 23:49:40 +0000
Message-ID: <502666.rc2978238955@nixpkgs.nixlore.dev>
In-Reply-To: <502666.patch.207cdb9ef119@nixpkgs.nixlore.dev>
References: <502666@nixpkgs.nixlore.dev> <502666.patch.207cdb9ef119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666#discussion_r2978238955
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
> @@ -117,14 +114,19 @@ stdenv.mkDerivation rec {
> [...]
>          mkdir -p $out/bin
>          ln -s $programPath $binaryPath
>      done
>  
> +    # create cached byte-code at build time, see https://docs.python.org/3/library/compileall.html
> +    # some vendored third-party code won't compile because it's still python 2, so compileall will
> +    # report an error, skip the file, and eventually exit 1, but we can safely ignore these.
> +    ${pythonEnv}/bin/python -m compileall $out/google-cloud-sdk || true

I'm more inclined to use something similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh:

```suggestion
    find $out/google-cloud-sdk -name "*.py" -exec ${python3}/bin/python -OO -m compileall @compileArgs@ {} + || true
```

You can (and probably should) also exclude the paths that errors out with find and remove `|| true`.
