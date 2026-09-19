From: "idoc1923" <idoc1923@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Sat, 19 Sep 2026 07:44:03 +0000
Message-ID: <538078.c5740280260@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-5740280260
X-GitHub-Login: idoc1923
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just reproduced this when running into an issue with Jellyfin.

0. User `maintenance` is a custom normalUser.
1. Use the following nix snippet:
```nix
{
        systemd.tmpfiles.rules = [
                "d /var/lib/test123 0750 maintenance maintenance -"
                "z /var/lib/test123 0750 maintenance maintenance --"
        ];
}
```
2. Run the following commands:
```
$ nixos-rebuild switch

$ ls -ld /var/lib/test123
drwxr-x--- 2 maintenance maintenance 40 Sep 19 12:22 /var/lib/test123/

$ rm -rf /var/lib/test123

$ nixos-rebuild switch
Checking switch inhibitors... done
Installing Lanzaboote to "/boot"...
Collecting garbage...
Successfully installed Lanzaboote.
activating the configuration...
setting up /etc...
reloading user units for maintenance...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/4gx41sqbks1wanfjlgyq2ysksgjcv7gq-nixos-system-tutu-26.11.20260917.e554fab

$ ls -ld /var/lib/test123/
ls: cannot access '/var/lib/test123/': No such file or directory
```

So the issue is `systemd-tmpfiles`' fault. I don't know where to ping nixos/systemd maintainers, hope you could do it for me.

## For Future Users:
As a temporary workaround run `systemd-tmpfiles --create` every time after a succesful `nixos-rebuild switch`.
