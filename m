From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-language-pack: 0.10.0 -> 0.13.0
Date: Fri, 14 Nov 2025 02:23:46 +0000
Message-ID: <461298.r3462498777@nixpkgs.nixlore.dev>
In-Reply-To: <461298@nixpkgs.nixlore.dev>
References: <461298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461298#pullrequestreview-3462498777
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aider-chat was broken by its dependency `pyarrow` (#461396):

```sh
nix log /nix/store/6agsxcc7ifxlxskb6jmz97pbbmnp741f-python3.13-pyarrow-20.0.0.drv | tail -n 10
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyarrow pyarrow.compute pyarrow.csv pyarrow.dataset pyarrow.feather pyarrow.flight pyarrow.fs pyarrow.json pyarrow.orc pyarrow.parquet
python3.13(97092,0x20bdf6080) malloc: *** error for object 0x1081f2de0: pointer being freed was not allocated
python3.13(97092,0x20bdf6080) malloc: *** set a breakpoint in malloc_error_break to debug
/nix/store/cl3z8l3pja2pxcrmvqbwx13x7wbfd94d-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 97092 Abort trap: 6              ( cd "$pythonImportsCheckOutput" && /nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
```
