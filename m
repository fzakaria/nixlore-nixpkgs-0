From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Sun, 12 Oct 2025 11:26:13 +0000
Message-ID: <442540.c3394200303@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3394200303
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > that would be great! @qbisi Could you check?
>
> ```
> > nix-build -I nixpkgs=$HOME/nixpkgs -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [])' -o result
> > result/bin/python3 -c 'import sys; print(sys._base_executable);'
> /home/qbisi/nixpkgs/result/bin/python3
> > /nix/store/83xiswnjb2n0993dg91p5dyc0rzwi90p-python3-3.13.7-env/bin/python3  -c 'import sys; print(sys._base_executable);'
> /nix/store/83xiswnjb2n0993dg91p5dyc0rzwi90p-python3-3.13.7-env/bin/python3
> 
> > result/bin/python3 -m venv --system-site-packages result-venv 
> > result-venv/bin/python3 -c 'import sys; print(sys._base_executable)'
> /home/qbisi/nixpkgs/result/bin/python3.13
> 
> > rm -rf result-venv
> > /nix/store/83xiswnjb2n0993dg91p5dyc0rzwi90p-python3-3.13.7-env/bin/python3 -m venv --system-site-packages result-venv 
> > result-venv/bin/python3 -c 'import sys; print(sys._base_executable)'
> /nix/store/83xiswnjb2n0993dg91p5dyc0rzwi90p-python3-3.13.7-env/bin/python3.13
> ```
>
> There was an [attempt](https://github.com/NixOS/nixpkgs/pull/448141) trying to resolve python executable sys.prefix to the realpath. But i would prefer patching python source rather than doing magic when wrapping python.

So IFIUC, all _base_prefix will (realpath or not) eventually point to the correct `-env` derivation which is great!
