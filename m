From: "BulbaWarrior" <BulbaWarrior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/blueman: blueman-applet systemd unit fails with bad-setting
Date: Wed, 29 Apr 2026 17:46:52 +0000
Message-ID: <514705.c4346147752@nixpkgs.nixlore.dev>
In-Reply-To: <514705@nixpkgs.nixlore.dev>
References: <514705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514705#issuecomment-4346147752
X-GitHub-Login: BulbaWarrior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, so the conflict is due to this line https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/desktops/blueman.nix#L32

And I guess the solution is to ether implement all the services provided by the package in the module and remove the 
```
systemd.packages = [pkgs.blueman];
```
or to remove the option for blueman-applet
