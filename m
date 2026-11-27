From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Fri, 27 Nov 2026 01:32:13 +0000
Message-ID: <540082.c7207367051@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7207367051
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/2b2177ebb542e63329cb2200a57373afbbf60654..dcbe3e5d18c138e4fdc92cbe2fa2a1b7711a9580 fixes failure on the end of chain `freqtrade` -> `pkgs/by-name/fr/freqtrade/ft-pandas-ta.nix` -> locally `setuptools` at `75.5.0`:
```log
[...]
Running phase: pythonMetadataCheckPhase
@nix { "action": "setPhase", "phase": "pythonMetadataCheckPhase" }
Executing pythonMetadataCheckPhase
The 'setuptools' derivation has version '75.5.0' but .dist-info/METADATA specifies version '75.5.0.post20261127'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```
by setting `dontCheckPythonMetadata = true`, not using `pyprojectVersionPatchHook` as it claims https://github.com/NixOS/nixpkgs/blob/c5645acdd80f312f08a279578e80037f332ebc8f/pkgs/development/interpreters/python/hooks/pyproject-version-patch-hook.py#L22
tried trimming the field `Version: 75.5.0.post20261127` in `setuptools.egg-info/PKG-INFO` but not affecting the returned value of [`importlib.metadata.version('setuptools')`](https://docs.python.org/3/library/importlib.metadata.html#importlib.metadata.version) in https://github.com/NixOS/nixpkgs/blob/c20ccd964bbc929ffc303c6a19cb76599eef87e5/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-retrieve.py#L1-L7
Also update it to `75.6.0`.
