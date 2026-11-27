From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Fri, 27 Nov 2026 01:46:39 +0000
Message-ID: <540082.c7207568629@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7207568629
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/dcbe3e5d18c138e4fdc92cbe2fa2a1b7711a9580..cdc278194f5b8d2c9d4bbc91ff608c6672305a0b fixes failure on the end of chain `freqtrade` -> `pkgs/by-name/fr/freqtrade/ft-pandas-ta.nix` -> locally `setuptools` at `75.6.0`:
```log
[...]
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14):
        setuptools<=75.6.0,>=61.0
                wanted: <=75.6.0,>=61.0
                found: 75.6.0.post20261127
```
by replace the source from github to pypi.
