From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-card.nix: `systemd.services.expand-root-partition.script` might fail
Date: Sun, 30 Aug 2026 01:42:58 +0000
Message-ID: <554294.c5466056253@nixpkgs.nixlore.dev>
In-Reply-To: <554294@nixpkgs.nixlore.dev>
References: <554294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554294#issuecomment-5466056253
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I think `lsblk -npo PARTN` relies on the udev database being populated to work, it shows up in `strace lsblk -npo PARTN` where it doesn't in `lsblk -npo MAJ:MIN`

I think the pure sysfs approach that avoids the `MAJ:MIN` only working on specific layouts bugs would be `partNum=$(cat /sys/class/block/$(basename $rootPart)/partition)` but I'm living out of a suitcase for the next couple months with no HW to actually try it on.  So I'm reluctant to open another PR when I can't test it very well, but that clearly has no udev ordering dependency and works on my laptop
