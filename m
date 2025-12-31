From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Wed, 31 Dec 2025 16:37:13 +0000
Message-ID: <461676.c3702484629@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-3702484629
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing bootctl status exit with status 1 with the latest proposed fix.

Invocation is `/nix/store/6yyyn7455xqhhk1p0bxld6k5vp3r4a3k-systemd-258.3/bin/bootctl --esp-path=/boot status --no-pager` -- the output looks fine, just the exit status is 1. And this causes switch-to-configuration to fail. (cc @arianvp -- this is a custom AWS AMI).

I see this which is suspicious:
```
Dec 31 13:44:34 nixos systemd[1]: Starting Update Boot Loader Random Seed...
Dec 31 13:44:34 nixos bootctl[778]: No ESP found, not initializing random seed.
```

Not sure why it's not finding the ESP -- when I run `bootctl --graceful random-seed` myself it works.

Creating an empty `/boot/loader/random-seed` and rebooting (on 258.3) did seem to fix the problem but I'm not certain this is the right thing to do.
