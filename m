From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Sat, 21 Nov 2026 17:50:55 +0000
Message-ID: <569853.c7066790399@nixpkgs.nixlore.dev>
In-Reply-To: <569853@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#issuecomment-7066790399
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I just tried to [follow the instructions for creating a PR for `systemd`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/README.md) for the first time and at step 4/5 the eval barfed with
```
       error: The option `nodes.machine.systemd.package' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `<redacted>/nixpkgs/nixos/tests/systemd-nsresourced-mountfsd.nix': <derivation systemd-262>
       - In `<redacted>/nixpkgs/nixos/lib/testing/nodes.nix': <derivation systemd-262>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
Since this is a new test - does `systemd.package` need a priority here for this sort of use case? Or is this an issue only because it's been reverted on `staging`?
