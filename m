From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: completely remove systemd-udev-settle.service
Date: Thu, 09 Apr 2026 05:43:50 +0000
Message-ID: <504510.c4211721507@nixpkgs.nixlore.dev>
In-Reply-To: <504510@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510#issuecomment-4211721507
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overlays or modules that assume the upstream unit file still exists in the systemd package will break at build or activation when that file is gone.

There are no more modules and there shouldn't be any package providing a unit with such a dependency. As I said, I checked all the packages that are installed with `systemd.packages`.

> Dropping systemd-udev-settle.service from the imported upstream units list and removing systemd.services.systemd-udev-settle.restartIfChanged should happen together 

Did you see the diff? Because I did just that.

> nixos/tests/misc.nix starts and waits on systemd-udev-settle.service for the mousedev subtest. Once the unit is gone, that subtest will fail 

Again, did you see the diff?
