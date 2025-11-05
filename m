From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: build single in-tree Linux kernel module
Date: Wed, 05 Nov 2025 10:52:17 +0000
Message-ID: <458785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458785
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically upstream https://wiki.nixos.org/wiki/Linux_kernel#Patching_a_single_In-tree_kernel_module

This would make it easier to test e.g. amdgpu patches:

```nix
# configuration.nix
{ config, ... }:
{
  boot.extraModulePackages = [
    ((config.boot.kernelPackages.kernel.buildInTreeModule "amdgpu").overrideAttrs {
      patches = [ ./suspend-is-broken-again.patch ];
    })
  ];
}
```

Maintainer ping: @thoughtpolice @TredwellGit @K900 @Ma27 @NeQuissimus @alyssais

[Contributor of that wiki section](https://wiki.nixos.org/w/index.php?title=Linux_kernel&diff=prev&oldid=4390): @lelgenio

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458785
