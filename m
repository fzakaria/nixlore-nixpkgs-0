From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: disk resources give 'Drive not found for target: /dev/nvme0n1p4' and information does not show
Date: Sun, 15 Mar 2026 19:18:23 +0000
Message-ID: <500003.c4063712633@nixpkgs.nixlore.dev>
In-Reply-To: <500003@nixpkgs.nixlore.dev>
References: <500003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500003#issuecomment-4063712633
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That code did [change](https://github.com/gethomepage/homepage/releases/tag/v1.4.5) in the past year, and I do believe that you need to change it to the mount point rather than device name. I tested by mounting a drive to `/media` and specifying `/media` as the disk name in your example and it is working for me (on nixpkgs#def3da69945bbe338c373fddad5a1bb49cf199ce).

I did notice that some of the other hardening options are hiding certain mounts. Anything in `/home/` will not mount because `PrivateUser` is set, and the same for `/tmp/` because of `PrivateTemp`. I think the safest way around these is to set the following, and use the bound path (i.e. `/media/`) as the disk attribute:

```nix
systemd.services.homepage-dashboard.serviceConfig.BindReadOnlyPaths = [ "/home/user/media:/media" ];
```

---

While you are debugging, you can enter the namespace of the unit with the following command, and use `df` to see mounts that are visible to the process:

```
sudo nsenter -a -t $(systemctl show --property MainPID --value homepage-dashboard.service)
```
