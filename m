From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 12:18:23 +0000
Message-ID: <475183.rc2655321810@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.340274bddbcf@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.340274bddbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655321810
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,165 +1,60 @@
> [...]
> +        else
> +            ${python3.interpreter} plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
> +        fi
> +      '';
> +      # See https://www.jetbrains.com/help/pycharm/2022.1/cython-speedups.html
> +    }
> +  );
>    patchSharedLibs = lib.optionalString stdenv.hostPlatform.isLinux ''

Feels like this could be packaged as a hook, `jetbrains.patchSharedLibsHook`. That way packages that use it could access it via callPackage args and its definition could be in a dedicated file.

Out of scope for this PR, I think.
