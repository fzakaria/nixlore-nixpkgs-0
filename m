From: "davidedellagiustina" <davidedellagiustina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cups permissions failure on 26.11: `unable to change ownership of "/etc/cups"`
Date: Thu, 10 Dec 2026 08:30:53 +0000
Message-ID: <600232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600232
X-GitHub-Login: davidedellagiustina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I updated to 26.11, these logs started appearing at every boot and wake from sleep:
```shell
$ sudo journalctl -u cups
...
Dec 09 09:54:06 castor cupsd[2930]: Unable to change ownership of "/etc/cups" - Bad file descriptor
Dec 09 09:54:06 castor cupsd[2930]: Unable to change ownership of "/etc/cups/cupsd.conf" - Bad file descriptor
Dec 09 09:54:06 castor cupsd[2930]: Unable to change ownership of "/etc/cups/cups-files.conf" - Bad file descriptor
...
```

On my system, `/etc/cups` is a symlink to `/etc/static/cups`, which is itself a symlink to `/var/lib/cups`. These are the contents:
```shell
$ la /var/lib/cups
total 36K
lrwxrwxrwx 1 root root  75 Dec 10 08:57 client.conf -> /nix/store/mdx2rghqjada44zj8ki40ws5sbjzgs0w-cups-progs/etc/cups/client.conf
lrwxrwxrwx 1 root root  74 Dec 10 08:57 cupsd.conf -> /nix/store/mdx2rghqjada44zj8ki40ws5sbjzgs0w-cups-progs/etc/cups/cupsd.conf
lrwxrwxrwx 1 root root  79 Dec 10 08:57 cups-files.conf -> /nix/store/mdx2rghqjada44zj8ki40ws5sbjzgs0w-cups-progs/etc/cups/cups-files.conf
lrwxrwxrwx 1 root root  54 Dec 10 08:57 path -> /nix/store/l4jji4hbijdyapy8zr3gjbkpbpr4nxk4-cups-progs
drwxr-xr-x 1 root lp    68 Dec 10 08:57 ppd
-rw------- 1 root lp   539 Dec 10 08:58 printers.conf
-rw------- 1 root lp   539 Dec  9 23:40 printers.conf.O
lrwxrwxrwx 1 root root  73 Dec 10 08:57 snmp.conf -> /nix/store/mdx2rghqjada44zj8ki40ws5sbjzgs0w-cups-progs/etc/cups/snmp.conf
drwx------ 1 root lp     0 Dec  8 15:34 ssl
-rw-r----- 1 root lp   391 Dec 10 08:58 subscriptions.conf
-rw-r----- 1 root lp   391 Dec  9 23:40 subscriptions.conf.O
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600232
