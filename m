From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virbr0 always DOWN
Date: Fri, 18 Jul 2025 04:33:18 +0000
Message-ID: <425874.c3086689046@nixpkgs.nixlore.dev>
In-Reply-To: <425874@nixpkgs.nixlore.dev>
References: <425874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425874#issuecomment-3086689046
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same issue. I tried the fix suggested by @jys1670 of allowing the interface "virbr0" and rebooted, but my Wi-Fi card `wlp5s0` wasn't active until I rebuilt with it included as well.

After including `wlp5s0`, the fix initially seemed not to work. However, I realized that you need to turn on the VM with that network for it to show as active.

**Before the VM is on:**
```
ip addr show virbr0
3: virbr0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc htb state DOWN group default qlen 1000
    link/ether 52:54:00:d4:a9:02 brd ff:ff:ff:ff:ff:ff
    inet 192.168.122.1/24 brd 192.168.122.255 scope global virbr0
       valid_lft forever preferred_lft forever
```
**When the VM is on:**
```
ip addr show virbr0
3: virbr0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc htb state UP group default qlen 1000
    link/ether 52:54:00:d4:a9:02 brd ff:ff:ff:ff:ff:ff
    inet 192.168.122.1/24 brd 192.168.122.255 scope global virbr0
       valid_lft forever preferred_lft forever
```
To me, this seems like a regression in the configuration. Why do we now need to explicitly trust these networks? Unless you're particularly cautious and prefer them off, I believe the default should be to trust these networks.

**Working configuration:**
```
networking = {
    hostName = "nixos"; # Define your hostname.
    networkmanager.enable = true;
    firewall = {
        trustedInterfaces = [ "wlp5s0" "virbr0" ];
    };
};
```
