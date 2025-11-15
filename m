From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Sat, 15 Nov 2025 02:32:30 +0000
Message-ID: <460730.c3535431293@nixpkgs.nixlore.dev>
In-Reply-To: <460730@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#issuecomment-3535431293
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying it out, and it seems to work so far (even tho some drives are not picked up).
One thing I had to add was a udev rule for NVMe drives:
```nix
    services.udev.extraRules = lib.optionalString cfg.smartmontools ''
      # Change NVMe devices to disk group ownership for S.M.A.R.T. monitoring
      KERNEL=="nvme[0-9]*", GROUP="disk", MODE="0660"
    '';
```
This is documented [here](https://beszel.dev/guide/smart-data#adjust-nvme-device-permissions).

Also, the docs mention the following:
> [!NOTE]  
> Then restart the agent. Note: If your systemd unit sets `NoNewPrivileges=yes`, file capabilities added to `smartctl` will not be usable by the agent.

So I guess, we need to set `NoNewPrivileges = !cfg.smartmontools`. Even tho `smartctl -a /dev/sda` or `smartctl -a /dev/nvme0` gives detailed information, beszel doesn't display much, most values are zero.
