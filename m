From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal-update.yaml Warp-Terminal auto update and rebuild.
Date: Fri, 05 Sep 2025 07:15:47 +0000
Message-ID: <440135.c3257326026@nixpkgs.nixlore.dev>
In-Reply-To: <440135@nixpkgs.nixlore.dev>
References: <440135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440135#issuecomment-3257326026
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To run your own update, you can use the maintainer scripts:
```
nix-shell maintainers/scripts/update.nix --argstr package warp-terminal
```
See [How are update scripts executed?](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#how-are-update-scripts-executed)

You can also use this to do updates for all packages you are a maintainer of:
```
nix-shell maintainers/scripts/update.nix --argstr maintainer "your-maintainer-attr-here"
```
...but if you use this, take care to commit and PR the updates separately.

I can't find your maintainers entry, so if you plan on helping to maintain the package you may wish to add it to the package's [`meta.maintainers`](https://github.com/NixOS/nixpkgs/blob/da26cdae89577523fc3bed9037c89253a5acbce2/pkgs/by-name/wa/warp-terminal/package.nix#L114-L118). See [How to become a maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer).

----

If you just want a more up-to-date package on your system, you can _override_ the nixpkgs package using `overrideAttrs`.

I've not tested this code, but a simple override defining `src` and `version` like this should work:
```nix
# E.g. for x86_64-linux:
warp-terminal.overrideAttrs rec {
  version = "0.2025.09.03.08.11.stable_03";
  src = builtins.fetchurl {
    url = "https://releases.warp.dev/stable/v${version}/warp-terminal-v${version}-1-x86_64.pkg.tar.zst";
    hash = "sha256-V1eDS7SQf4oJLiW9OroT9QKPryQWutXhILAlb7124ks=";
  };
}
```
...the ability to create such tweaks to packages is one of the core advantages of how nixpkgs 😁

See [`<pkg>.overrideAttrs`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideAttrs)
