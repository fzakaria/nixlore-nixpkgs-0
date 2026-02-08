From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Sun, 08 Feb 2026 19:41:23 +0000
Message-ID: <488199.c3868066516@nixpkgs.nixlore.dev>
In-Reply-To: <488199@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#issuecomment-3868066516
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah... As a hotfix, let's remove the `config.systemd.tmpfiles.settings` and set `unsafeFollowSymlinks = true` for the preset?
> 
> _Originally posted by @SomeoneSerge in https://github.com/NixOS/nixpkgs/issues/488199#issuecomment-3867956318_

Sure! 

There's a copy of the original proposal [here](https://github.com/cameronraysmith/nixpkgs/tree/fix-userborn-nrm-recursion-driverSearchPath) for future reference.

Now the first commit removes the tmpfiles read and sets `unsafeFollowSymlinks = true`. The second adds `hardware.graphics.enable = lib.mkDefault true` to the nvidia-gpu preset, since it still accesses `hardware.graphics.package` and `extraPackages`.
