From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Mon, 11 May 2026 12:40:15 +0000
Message-ID: <501336.c4420761685@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4420761685
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my testing, it seems the root cause of this issue is that libvirtd removes `/var/lib/systemd/credential.secret` for some reason (to verify, check if the file exists after libvirtd fails). With that in mind, a possible workaround may be to set that path as read-only for the service(?), or bind-mounting the file to prevent it from getting deleted.
```nix
{ lib, ... }:
{
  # Option 1: making the file read-only for libvirtd
  systemd.services.libvirtd.serviceConfig = {
    ReadOnlyPaths = [ "/var/lib/systemd/credential.secret" ];
  };

  # Option 2: bind-mounting the file
  systemd.mounts = lib.singleton {
    what = "/var/lib/systemd/credential.secret";
    where = "/var/lib/systemd/credential.secret";
    options = "bind";

    wantedBy = [ "local-fs.target" ];
    before = [ "local-fs.target" ];
  };
}
```
