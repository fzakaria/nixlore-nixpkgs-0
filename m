From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Tue, 17 Feb 2026 10:20:58 +0000
Message-ID: <488429.c3913686273@nixpkgs.nixlore.dev>
In-Reply-To: <488429@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#issuecomment-3913686273
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `nixosTests.hibernate` and thus it's now blocking the `nixos-unstable` channel.

The test now reliably prints errors after several seconds and soon after that it keeps hanging indefinitely.  (I bisected to here.)  Example log on Hydra:
https://cache.nixos.org/log/1f3bd8q89wdigb9x948qxndshgnmjbcz-vm-test-run-hibernate.drv

Locally it's easier to see thanks to colors in the log, but you can watch e.g. for `Failed to restart backdoor.service`
