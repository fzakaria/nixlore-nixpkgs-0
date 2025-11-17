From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.osmnx:_2.0.0_=E2=86=92_2.0.6?=
Date: Mon, 17 Nov 2025 10:57:55 +0000
Message-ID: <462328.c3541174228@nixpkgs.nixlore.dev>
In-Reply-To: <462328@nixpkgs.nixlore.dev>
References: <462328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462328#issuecomment-3541174228
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is the reason of `aarch64-darwin` failure ? `osmnx` just [started to fail](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.osmnx.aarch64-darwin/all) on dependency failure. Is this the case ?
> 
> Looks like that:
> 
> ```shell
> python3.12-pyarrow> python3.12(22856,0x1f100e140) malloc: *** error for object 0x104daade0: pointer being freed was not allocated
> python3.12-pyarrow> python3.12(22856,0x1f100e140) malloc: *** set a breakpoint in malloc_error_break to debug
> python3.12-pyarrow> /nix/store/9gn8wpa5bm070w787x260b9yhdcs9zc3-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 22856 Abort trap: 6              ( cd "$pythonImportsCheckOutput" && /nix/store/9m8pfvyz8v5nxck085b1mix0rcpnrm4s-python3-3.12.12/bin/python3.12 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
> ```

Thanks, let's merge this PR then fix pyarrow on Darwin in other PR.
