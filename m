From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: enable tests on darwin
Date: Thu, 20 Nov 2025 20:19:12 +0000
Message-ID: <456269.c3559895950@nixpkgs.nixlore.dev>
In-Reply-To: <456269@nixpkgs.nixlore.dev>
References: <456269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456269#issuecomment-3559895950
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on macOS because `pyarrow` fails to build:

```
python3.13(88598,0x20ba02080) malloc: *** error for object 0x10813ade0: pointer being freed was not allocated
python3.13(88598,0x20ba02080) malloc: *** set a breakpoint in malloc_error_break to debug
/nix/store/cl3z8l3pja2pxcrmvqbwx13x7wbfd94d-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 88598 Abort trap: 6              ( cd "$pythonImportsCheckOutput" && /nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
```
