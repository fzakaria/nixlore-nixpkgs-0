From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stevenblack-blocklist: entry "fe80::1%lo0 localhost" crashes dnsmasq, breaking DHCP on libvirt networks
Date: Mon, 01 Jun 2026 16:01:22 +0000
Message-ID: <525573.c4594305836@nixpkgs.nixlore.dev>
In-Reply-To: <525573@nixpkgs.nixlore.dev>
References: <525573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525573#issuecomment-4594305836
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that there's an issue with libvirt's dnsmasq and stevenblack-blocklist. I think the issue is even weirder, in my case, dnsmasq gets aborted.

Here's a reproducer without `libvirt`:

```bash
nix build "nixpkgs#stevenblack-blocklist"
nix run "nixpkgs#dnsmasq" -- -d -p 1234 -H ./result/hosts
```

Logs:

```log
dnsmasq: started, version 2.92rel2 cachesize 150
dnsmasq: compile time options: IPv6 GNU-getopt DBus no-UBus no-i18n IDN DHCP DHCPv6 no-Lua TFTP conntrack ipset nftset auth DNSSEC loop-detect inotify dumpfile
dnsmasq: reading /etc/resolv.conf
dnsmasq: using nameserver XX.XX.XX.XX#53
dnsmasq: read /etc/hosts - 4 names
dnsmasq: bad address at ./result/hosts line 22
*** buffer overflow detected ***: terminated
fish: Job 1, 'nix run nixpkgs#dnsmasq -- -d -…' terminated by signal SIGABRT (Abort)
```

To me, it seems that the bad address isn't responsible for the error: I tried making a smaller `hosts` file, but with the `fe80::1%lo0 localhost` entry, and while I see the `dnsmasq: bad address at hosts line 22` error, dnsmasq does start.

It seems the size of the hosts file and maybe an upstream bug is at play.
