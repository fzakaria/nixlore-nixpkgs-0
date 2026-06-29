From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix streamLayeredImage wrapper shebang when cross compiling
Date: Mon, 29 Jun 2026 14:04:46 +0000
Message-ID: <536230.c4833452916@nixpkgs.nixlore.dev>
In-Reply-To: <536230@nixpkgs.nixlore.dev>
References: <536230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536230#issuecomment-4833452916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   Tested on `x86_64-linux`:

   | Attribute | Result |
   |---|---|
   | `dockerTools.examples.layered-image` | ✓ builds |
   | `pkgsCross.aarch64-multiplatform.dockerTools.examples.bashNoTagStreamLayered` | ✓ builds |
   | `pkgsCross.aarch64-multiplatform.dockerTools.examples.layered-image` | ✓ builds (tar.gz produced via stream script) |

   Verified the cross-built `streamLayeredImage` wrapper shebang now points at a build-platform bash:

```console
$ head -1 result
#! /nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash -e
$ file /nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash
ELF 64-bit LSB pie executable, x86-64, ...
```
