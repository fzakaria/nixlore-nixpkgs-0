From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sun, 16 Nov 2025 01:11:13 +0000
Message-ID: <461884.c3537256348@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3537256348
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt thanks for your work, i have a remote aarch64-darwin machine however without rosetta so i can't test it. But we can compare the build result hash. Here is my tests on local x86_64-linux machine.
```
> cd $HOME/nixpkgs
> git rev-parse HEAD
2a1f3303bfc736cdb23bc593ff72079d82b5a589
> nix-build -E 'with import ./. {}; python3.withPackages (ps: [ ps.requests ])'
> nix hash path $(readlink result)
sha256-bwshBkiMHwQJSoJvlB/4e97wBdDKW1n8xdm9TjKYboI=
> result/bin/python -c "import sys; print(sys.executable, sys.prefix); import requests"
/home/qbisi/nixpkgs/result/bin/python /home/qbisi/nixpkgs/result
```
