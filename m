From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clevis-luks-askpass: build clevis against the initrd systemd
Date: Mon, 07 Dec 2026 18:22:49 +0000
Message-ID: <587954.c7491862616@nixpkgs.nixlore.dev>
In-Reply-To: <587954@nixpkgs.nixlore.dev>
References: <587954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587954#issuecomment-7491862616
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing: this is no longer needed. 861365f02 ("systemd: restore rootprefix lookup path patch") reverted 7dd02a6, so `config.systemd.package` is `pkgs.systemd` again. `nixosTests.installer.clevisLuksAskpass` passes on Hydra without this change on both unstable (https://hydra.nixos.org/build/356694664) and release-26.11 (https://hydra.nixos.org/build/356446103).

The mismatch can still happen if someone sets a custom `boot.initrd.systemd.package`, but nothing is broken now, so I'll leave that unless someone hits it.

Thanks @gaelj for the reviews!
