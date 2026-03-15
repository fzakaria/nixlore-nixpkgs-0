From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: Wake on WLAN requires manual enabling after every boot
Date: Sun, 15 Mar 2026 19:08:38 +0000
Message-ID: <500173.c4063694788@nixpkgs.nixlore.dev>
In-Reply-To: <500173@nixpkgs.nixlore.dev>
References: <500173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500173#issuecomment-4063694788
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is implemented via a .link file, and changes to these files are not applied automatically by udevd, not even if the interface is brought down. If you want to trigger the changes manually without rebooting, see what `systemd.link(5)` says:

> ```
> Example 3. (Re-)applying a .link file to an interface
> 
> After a new .link file has been created, or an existing .link file modified, the new settings may be applied to the
> matching interface with the following commands:
> 
>    $ sudo udevadm control --reload
>    $ sudo ip link set eth0 down
>    $ sudo udevadm trigger --verbose --settle --action add /sys/class/net/eth0
> ```
