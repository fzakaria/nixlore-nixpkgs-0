From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skaware-packages: why not use pkg-config?
Date: Tue, 21 Jul 2026 17:40:54 +0000
Message-ID: <544293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544293
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently, packages in `skaware-packages` explicitly declare all dependency paths in their configure flags:

```nix
    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
    "--with-include=${skalibs.dev}/include"
    "--with-include=${execline.dev}/include"
    "--with-lib=${skalibs.lib}/lib"
    "--with-lib=${execline.lib}/lib"
    "--with-dynlib=${skalibs.lib}/lib"
    "--with-dynlib=${execline.lib}/lib"
```

and packages such as `skalibs` are missing `pkg-config` files in their outputs for consumption by other programs.

Is there any reason for this, or should we switch to using `pkg-config` throughout skaware-packages? We should at least expose the `.pc` files for `skalibs` and other libraries.

Found this when helping @Dr-McFish out with polishing up [`s6-overlay-nix`](https://github.com/Dr-McFish/s6-overlay-nix).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544293
