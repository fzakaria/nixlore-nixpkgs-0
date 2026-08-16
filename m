From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 16:57:46 +0000
Message-ID: <553326.rc3792280979@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792280979
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
> @@ -5,10 +5,32 @@
> [...]
> +            ${python3.interpreter} plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
> +        else
> +            ${python3.interpreter} plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
> +        fi
> +      '';
> +      # See https://www.jetbrains.com/help/pycharm/2022.1/cython-speedups.html
> +    }
> +  );

I think this would be better as a setup-hook instead of an override.

Something like:
```nix
/**
  See https://www.jetbrains.com/help/pycharm/2022.1/cython-speedups.html
*/
makeSetupHook
  {
    name = "cpython-debug-speedups-hook";
    substitutions = {
      shell = lib.getExe bash;
      python = python3.interpreter;
    };
    meta = {
      description = "Setup hook that ...";
      teams = [ lib.teams.jetbrains ];
    };
  }
  (writeScript "cpython-speedups-hook.sh" ''
      #!@shell@

      compileCpythonDebugSpeedupsHook() {
        echo "compiling cython debug speedups" >&2
        if [[ -d plugins/python-ce ]]; then
            @python@ plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
        else
            @python@ plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
        fi
      }

      preInstallHooks+=(compileCpythonDebugSpeedupsHook)
  '')
```
(note, `substitutions` is mostly useful if you move the script to a separate .sh file. If you have it inline you can also use `${}` interpolation)

---

Adding `python3`/`setuptools` dependencies shouldn't need any hooks or overrides;  we can just add `[ python3 setuptools ]` to both `pycharm` and `pycharm-oss`'s respective `buildInputs` attributes. No need to keep that DRY.

In theory, a hook could do:

this abomination
```nix
/**
  See https://www.jetbrains.com/help/pycharm/2022.1/cython-speedups.html
*/
makeSetupHook
  {
    name = "add-python3-setuptools-hook";
    propagatedBuildInputs = [ python3 setuptools ];
  }
  (writeScript "add-python3-setuptools-hook.sh" "# No-op")
```
But this seems very backwards.
