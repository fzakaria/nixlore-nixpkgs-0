From: "Pulsar33550336" <Pulsar33550336@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: stops decrypting local volumes after only 2 tries
Date: Tue, 23 Jun 2026 01:26:18 +0000
Message-ID: <534360.c4774746571@nixpkgs.nixlore.dev>
In-Reply-To: <534360@nixpkgs.nixlore.dev>
References: <534360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534360#issuecomment-4774746571
X-GitHub-Login: Pulsar33550336
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. This does not appear to be a nixpkgs issue, nor does it seem to be a systemd-boot problem.
2. On Ubuntu, you can modify the `tries=N` parameter in `/etc/crypttab` to set the maximum number of attempts, with `0` meaning unlimited. (see also: `man:CRYPTTAB(5)`)
3. On NixOS, you can modify this option via the NixOS option [`boot.initrd.luks.devices.<name>.crypttabExtraOpts`](https://search.nixos.org/options?channel=26.05&query=boot.initrd.luks.devices.%3Cname%3E.crypttabExtraOpts).
