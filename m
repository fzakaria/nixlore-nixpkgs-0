From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux
Date: Thu, 25 Sep 2025 12:34:53 +0000
Message-ID: <437788.c3333725701@nixpkgs.nixlore.dev>
In-Reply-To: <437788@nixpkgs.nixlore.dev>
References: <437788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437788#issuecomment-3333725701
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no dirty state and no overlays in `~` I assume?

I don't even know how to produce such, so I guess no.

> two chemically clean identical 2-core VMs

Precisely speaking, specifically for this issue I created one VM with just config from nixos-generate-config, plus:

* `boot.kernelParams = [ "console=ttyS0,115200n8" ];`
* `environment.systemPackages = with pkgs; [ tmux vim git ];`

Then I checked out 9e9231fc27b7acc0095e61efdafa69ddfe0da9ec and made two clones of the machine.

> Is the result VM-specific or dependent on the commands you provided?

Well, on one clone of the machine I ran the command with `--cores 1`, on the other without. This produced results as in https://github.com/NixOS/nixpkgs/issues/437788#issuecomment-3330428509.
