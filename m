From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.jax (with CUDA)
Date: Fri, 26 Sep 2025 14:10:29 +0000
Message-ID: <445824.c3338912887@nixpkgs.nixlore.dev>
In-Reply-To: <445824@nixpkgs.nixlore.dev>
References: <445824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445824#issuecomment-3338912887
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @samuela for checking. The tests passed on my puny laptop using an overlay to reduce the worker count:
```console
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/659e1897c70b112dee2ca33c96390c4c4ae1130b.tar.gz \
  --expr 'with import <nixpkgs> { 
    config = { 
      allowUnfree = true; 
      cudaSupport = true; 
    }; 
    overlays = [
      (self: super: {
        python312Packages = super.python312Packages.override {
          overrides = pythonSelf: pythonSuper: {
            jax = pythonSuper.jax.overrideAttrs (oldAttrs: {
              pytestFlags = [
                "--numprocesses=2"
                "-Wignore::DeprecationWarning"
              ];
            });
          };
        };
      })
    ];
  }; python312Packages.jax' \
  --builders ''
```
`...`
```console
....................................................                     [100%]
============== 29960 passed, 20204 skipped in 6905.74s (1:55:05) ===============
Finished executing pytestCheckPhase
pytestCheckPhase completed in 1 hours 55 minutes 10 seconds
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/5mih32wn6cj4zzribx9r9sckqjr4ng2m-python3.12-jax-0.7.2
```
I think there must be a quirk when using nixbuild.net, I'll report it. Thanks again!
