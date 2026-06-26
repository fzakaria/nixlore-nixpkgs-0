From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Fri, 26 Jun 2026 23:25:52 +0000
Message-ID: <535733.c4814079640@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814079640
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with NixOS, but the above seems to imply that `nightly-20260310+b99cadb` doesn't work, but `nightly-20260621+6cffa91` works. However, these do not seem to be directly compared because the ways to set up `ble.sh` seem different. For example, what happens when you use `b99cadb` with [the new setting in your home-manager-config](https://codeberg.org/giggio/home-manager-config/commit/9ee4d9d2ebb1a822eb1775d4b061d7ae1087b332#diff-c05bd2de6f96aeae6d670bdf6fb800d1ffa2d68d). Or, what happens when you use `6cffa91` with [the older setting of `blesh.overrideAttrs` shown in the original report](https://github.com/NixOS/nixpkgs/issues/535733#issue-4753645760)?

Both `b99cadb` and `6cffa91` work fine with the new file in `pkgs/bash/blesh/blesh.nix`.
I initially created `pkgs/bash/blesh/blesh.nix` and used the older version (`b99cadb`), as that is what I was using before the updates in nixpkgs. It worked. Then I updated to the latest nightly, only changing to commit to `6cffa91`.

That `blesh.nix` is actually the same one from commit 4e464d9ca765b1654a7c7ef30053925cf2904c2b, I only changed the source to use blesh commit `6cffa91`.

The changes added on June 10th break Blesh in NixOS, starting with commit 731a3d5565ee31a2dcd91e1d33950e3d36febc47. I'm not sure why. Here is the full history: https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/bl/blesh/package.nix
