From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python{2,3}Packages.pythonImportChecksHook: use a "clean" $PYTHONPATH
Date: Tue, 04 Nov 2025 18:57:27 +0000
Message-ID: <458558.rc2491733918@nixpkgs.nixlore.dev>
In-Reply-To: <458558.patch.cb18fc610ee1@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev> <458558.patch.cb18fc610ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558#discussion_r2491733918
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
> @@ -14,11 +14,10 @@ pythonImportsCheckPhase() {
> [...]
>              pythonImportsCheckOutput=$python
>          fi
> -        export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$PYTHONPATH"
>          # Python modules and namespaces names are Python identifiers, which must not contain spaces.
>          # See https://docs.python.org/3/reference/lexical_analysis.html
>          # shellcheck disable=SC2048,SC2086
> -        (cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})
> +        (export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$cleanPythonPath" && cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})

Should almost definitely warn (or even bail?) if `cleanPythonPath` isn't set, which would be when one uses the hook directly outside of `buildPythonPackage`.
