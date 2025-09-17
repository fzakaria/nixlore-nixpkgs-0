From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Error: netavark: iptables: No such file or directory (os error 2)
Date: Wed, 17 Sep 2025 14:13:25 +0000
Message-ID: <443714.c3303209793@nixpkgs.nixlore.dev>
In-Reply-To: <443714@nixpkgs.nixlore.dev>
References: <443714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443714#issuecomment-3303209793
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that is important to mention it that running podman through `virtualisation.podman` works, because on that PR the `iptables` and `nftables` was added to the `virtualisation.podman.extraPackages` as we can see [here](https://github.com/NixOS/nixpkgs/pull/365847/files#diff-fb00d73a1810e1d2abfe5e31847003f6cec5cb837b7f26d0c893a689eca9edf2R235-R238), if we just install the package it will not work:

```
$ nix shell nixpkgs#podman

$ podman --version
podman version 5.6.0

$ podman run --network podman --rm hello-world
Error: netavark: iptables: No such file or directory (os error 2)
```

I think the fix for this is either add back again iptables or add nftables to the [binPath](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/po/podman/package.nix#L42-L46) might solve the issue.
