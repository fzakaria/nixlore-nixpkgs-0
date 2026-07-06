From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Mon, 06 Jul 2026 07:19:44 +0000
Message-ID: <501336.c4890126510@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4890126510
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code deleting `/var/lib/systemd/credential.secret` is inside systemd: https://github.com/systemd/systemd/blob/67f72f17653753b1f067a6ed5027b2334b5e7602/src/shared/creds-util.c#L610-L627

This only happens if the current `/etc/machine-id` is different from the old `machine-id`.
Maybe the fix is to persist `/etc/machine-id` properly with `environment.etc`?
```nix
{
  environment.etc.machine-id = {
    mode = "symlink"; # "direct-symlink" might work too
    source = "/path/to/real/machine-id";
  };
}
```
