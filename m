From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: defaultGateway as string no longer works
Date: Sat, 23 May 2026 10:23:52 +0000
Message-ID: <507838.c4525049935@nixpkgs.nixlore.dev>
In-Reply-To: <507838@nixpkgs.nixlore.dev>
References: <507838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507838#issuecomment-4525049935
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this same bug and spent a couple of hours tracking it down. The primary cause is the following logic in `nixos/modules/tasks/network-interfaces-scripted.nix` created as part of #515773:

https://github.com/NixOS/nixpkgs/blob/66c032d2e29026209650da133ae6c99490b04d5d/nixos/modules/tasks/network-interfaces-scripted.nix#L83-L97

This is used to guess the interface that the default gateway is on:

https://github.com/NixOS/nixpkgs/blob/66c032d2e29026209650da133ae6c99490b04d5d/nixos/modules/tasks/network-interfaces-scripted.nix#L109

The main issue with this is that this doesn't work for some cloud providers, where the default gateway is completely unrelated to any interface addresses (see also https://github.com/nix-community/nixos-images/issues/242).

---

For instance, in my case, I was configuring a Hetzner VM which had an `eth0` interface which reflected the entire Internet and had a public IPv4 address: [all public addresses modified to be fake in the following samples]
```
[root@agamemnon:~]# ip a
...
eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 90:a0:30:40:50:60 brd ff:ff:ff:ff:ff:ff
    inet 5.0.0.1/32 scope global eth0
       valid_lft forever preferred_lft forever
...
```However, the default gateway was an internal address that was completely unrelated to this:
```
[root@agamemnon:~]# ip r
default via 172.31.1.1 dev eth0 proto static
172.31.1.1 dev eth0 proto static scope link
```
When I upgraded the system, the `gateway4Iface` list was empty, and so the code completely failed to detect that a default gateway should be set, and therefore did not set any default gateway:
```
[root@agamemnon:~]# ip r
172.31.1.1 dev eth0 proto static scope link
```
So the system found itself with no route to send packets anywhere.

---

In the original PR, the issue of possibly guessing the wrong interface [is brought up in the review comments](https://github.com/NixOS/nixpkgs/pull/481473/changes#r2931994865):
>  > [I] would prefer to just enforce networking.defaultGateway.interface to be set if you configure addresses on more than one interface, but it's also scripted networking, which I stopped using a while ago, so I don't have a super strong opinion on it.
>
> Uhm, I thought about this: I figured that since the networkd backend manages to do it without explicitely setting the interface, the other backend ought to do as well. It would be slightly less convenient for the users but not that big of a deal. If you think this is too magic I can drop it.

In my opinion, this is the correct solution: setting `defaultGateway` as a string should be prohibited, and the `interface` key should be required. It seems to be essentially an accident that the original specification as a string without any extra elaboration worked at all.
