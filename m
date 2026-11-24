From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/amazon-image: build with systemd-repart
Date: Tue, 24 Nov 2026 11:20:49 +0000
Message-ID: <582325.c7129978369@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325#issuecomment-7129978369
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up: this broke all our NixOS EC2 instances at work. We are unable to boot them now.

We were happily using Grub, then did a `flake.lock` update, then `nixos-update` service has been triggered, then reboot, then nothing.

I guess:

> Existing instances keep their boot loader and boot mode.

This is not true.

**Looking for a proper way to keep using Grub and avoid the switch to limine.**
