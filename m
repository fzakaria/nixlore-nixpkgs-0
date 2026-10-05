From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Mon, 05 Oct 2026 21:06:08 +0000
Message-ID: <486070.c6002919278@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-6002919278
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble reproducing that segfault. I added 

```nix
          test = pkgs.mkShell {
            packages = [
              (pkgs.python3.withPackages (
                ps: with ps; [
                  cadquery
                ]
              ))
            ];
          };
```

to [my flake.nix](https://github.com/cjshearer/cweep/blob/main/flake.nix) and created a `test.py` file with execute permissions:

```py
#!/usr/bin/env python3

import cadquery as cq
from cadquery.vis import show

if __name__ == "__main__":
    result = cq.Workplane("front").rect(10, 10)
    show(result)
```

Then I created a fresh terminal instance in the repo and ran:

```
nix develop .#test
python test.py
python3 test.py
./test.py
```

and all of them worked, launching a cq viewer.

Could this be a desktop environment thing? I'm running Cosmic from the `sisyphus` host defined [here](https://github.com/cjshearer/nixos-config).
