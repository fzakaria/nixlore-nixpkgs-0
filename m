From: "benjaminhottell" <benjaminhottell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Wed, 27 Aug 2025 12:30:42 +0000
Message-ID: <431973.c3228017526@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3228017526
X-GitHub-Login: benjaminhottell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I got around this in my derivation by intentionally downloading setuptools 79.0.1 as you can see here: https://github.com/benjaminhottell/nix-rocm-pytorch/blob/main/derivations/setuptools-79_0_1.nix

I then set up a special python for pytorch's build process with that specific setuptools included:
```
{ pkgs ? import <nixpkgs> {} }:
let
  # Version specified in requirements as: <80.0
  setuptools = pkgs.callPackage ./setuptools-79_0_1.nix { inherit pkgs; };
 };

  # The python instance with pytorch's dependencies installed
  python-build = (pkgs.python312.withPackages(pypkgs: [
    
    # ...

    # Discovered by running and letting it crash
    setuptools

    # ...
  ]));

in
  python-build
```
This is because pytorch only supports (to my knowledge) versions under version 80.0.0

I believe the version of setuptools that you get from `python3Packages.setuptools` is greater than 80.0.0
```
nix-shell -p python3Packages.setuptools
python3 -c 'import setuptools; print(setuptools.__version__)'
```
Skimming through your PR, I believe you are currently patching out the requirements to make a version greater than 80.0.0 work anyway.
```
    substituteInPlace pyproject.toml \
      --replace-fail "setuptools>=62.3.0,<80.0" "setuptools"
```
I have not tried this, and I am unsure if that will work. In my experience the setup.py script is rather smart and you may need to patch more than the pyproject.toml entry.
