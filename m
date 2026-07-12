From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Sun, 12 Jul 2026 15:40:04 +0000
Message-ID: <501336.c4951761107@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4951761107
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add the following:

configuration.nix
```
    environment.etc = {
        "machine-id".text = "...";
        "machine-id".mode = "0644";
```

hardware-configuration.nix
```
    fileSystems."/var/lib/systemd" =
        { device = "tank/encZFS/Nixos/v/systemd";
          fsType = "zfs";
        };

    fileSystems."/var/lib/libvirt" =
        { device = "/data/var_lib_libvirt";
          fsType = "none";
          options = [ "bind" ];
        };
```

First I tried only with persisted systemd and libvirt folder but that did not work. I also had to persist the ``machine-id`.
