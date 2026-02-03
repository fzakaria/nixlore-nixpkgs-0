From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cockpit: plugins python versions collision
Date: Tue, 03 Feb 2026 20:41:03 +0000
Message-ID: <486590.c3843542186@nixpkgs.nixlore.dev>
In-Reply-To: <486590@nixpkgs.nixlore.dev>
References: <486590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486590#issuecomment-3843542186
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, seems not to be enough : 
```
cockpit-plugins-env> pkgs.buildEnv error: two given paths contain a conflicting subpath:
cockpit-plugins-env>   `/nix/store/bwd7zn7h5lvwrwz55mx5av2x809182ba-python3-3.12.12-env/bin/2to3' and
cockpit-plugins-env>   `/nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/bin/2to3'
cockpit-plugins-env> hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
cockpit-plugins-env> hint: `pkgs.nix-diff` can be used to compare derivations
error: Cannot build '/nix/store/965v0inghap67i027ka23iw93x51zf4p-cockpit-plugins-env.drv'.
       Reason: builder failed with exit code 25.
       Output paths:
         /nix/store/q7s41jyw48mlfkkd1qs0qpkm4l264qsm-cockpit-plugins-env
       Last 5 log lines:
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/bwd7zn7h5lvwrwz55mx5av2x809182ba-python3-3.12.12-env/bin/2to3' and
       >   `/nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/bin/2to3'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
       For full logs, run:
         nix log /nix/store/965v0inghap67i027ka23iw93x51zf4p-cockpit-plugins-env.drv
building '/nix/store/yfh11w4pjrxab9bjaapa4bq148qfix1r-nginx.conf.drv'...
error: Cannot build '/nix/store/5wr21n9kz4djnbn2zpqc96w4pwiljwpm-cockpit-share.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jpl72fl27f8v2kz46iva8iv1iaqh6zz1-cockpit-share
error: Cannot build '/nix/store/k1k7zb4h7qkhr64ijqfgzfs7h9cgyaf7-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dsr5w3znzsly9k3z16bapybyyx73ncy1-etc
error: Build failed due to failed dependency
error: Cannot build '/nix/store/0bs9a57qp6d8sa32b646bp1pn9c9qv1g-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z0pl6c0sy5p8w7ybikj620rxn1s8bw66-activate
error: Cannot build '/nix/store/ms8dxh6c7nvw538ls5ypzy6fpx0v1r5r-nixos-system-jonquille-26.05.20260203.e6eae2e-patched.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fsxmn56hr02vgnq3g2xpxkfp88wpz42h-nixos-system-jonquille-26.05.20260203.e6eae2e-patched
error: Build failed due to failed dependency
```
