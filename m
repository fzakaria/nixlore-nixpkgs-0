From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/vmware-guest.nix: Unable to mount filesystem after flake update
Date: Mon, 06 Jul 2026 09:00:56 +0000
Message-ID: <536590.c4890945147@nixpkgs.nixlore.dev>
In-Reply-To: <536590@nixpkgs.nixlore.dev>
References: <536590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536590#issuecomment-4890945147
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started looking at putting together a PR to apply @LordGrimmauld's suggestion, but...

> The substitute should probably point to `/run/wrappers/bin/fusermount3`, then setting `programs.fuse.enable = true;` could actually do something.

Is that right? I could be wrong, but that seems like introducing a NixOS dependency on a nixpkgs package, which would presumably break anyone who installs `open-vm-tools` on a foreign distro, if that's even a thing that makes sense to do.

I'm seeing the same issue, and something somewhere in my NixOS config is already causing the setuid `fusermount{,3}` wrappers to exist. If I `strings` the `vmhgfs-fuse` binary I can see the only references to fusermount are to `/nix/store/aajszr3grpi53rdl1n9gljalal44yfn8-fuse-3.17.4-bin/bin/fusermount3` though.

```
$ nixos-version
26.11.20260616.567a49d (Zokor)
$ nix --version
nix (Nix) 2.34.7
$ vmhgfs-fuse --version
vmhgfs-fuse: version 1.6.12.0

FUSE library version 3.17.4
using FUSE kernel interface version 7.40
fusermount3 version: 3.17.4
```
