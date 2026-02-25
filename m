From: "Youwes09" <Youwes09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-mono: Failure on dependency with python313Packages.picosvg
Date: Wed, 25 Feb 2026 15:08:59 +0000
Message-ID: <493679.c3959962976@nixpkgs.nixlore.dev>
In-Reply-To: <493679@nixpkgs.nixlore.dev>
References: <493679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493679#issuecomment-3959962976
X-GitHub-Login: Youwes09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those still facing this issue in nixpkgs unstable and don't want to switch to stable, you can use 
```
              (final: prev: {
                pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
                  (python-final: python-prev: {
                    picosvg = python-prev.picosvg.overridePythonAttrs (oldAttrs: {
                      doCheck = false;
                    });
                  })
                ];
              })
```
in your flake.nix under nixpkgs.overlays to fix it.
