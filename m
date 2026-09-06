From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prl-tools: Fails to start processes, including clipboard sync
Date: Sun, 06 Sep 2026 01:22:24 +0000
Message-ID: <556291.c5556045471@nixpkgs.nixlore.dev>
In-Reply-To: <556291@nixpkgs.nixlore.dev>
References: <556291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556291#issuecomment-5556045471
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service is running, but the clipboard doesn’t work. I see two defunct prlcc processes when running ps.

EDIT: here:
```shell
[test@nixos:~]$ systemctl --user status prlcc
● prlcc.service - Parallels Control Center
     Loaded: loaded (/etc/systemd/user/prlcc.service; enabled; preset: ignored)
     Active: active (running) since Sat 2026-09-05 19:07:45 PDT; 37s ago
 Invocation: 00bcfab2f0cb4eb2a11fec8b8182e6d2
   Main PID: 1711 (.prlcc-wrapped)
      Tasks: 9 (limit: 9421)
     Memory: 1.3M (peak: 3M)
        CPU: 48ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/prlcc.service
             ├─1711 /nix/store/nr1ky61nk1yv28hangdg3a9vhyy40bwv-prl-tools-26.4.1-57516/bin/prlcc
             └─1718 ./prlshprof

Sep 05 19:07:45 nixos systemd[1647]: Started Parallels Control Center.

[test@nixos:~]$ ps ax | grep -i prl
    600 ?        Ssl    0:00 /nix/store/nr1ky61nk1yv28hangdg3a9vhyy40bwv-prl-tools-26.4.1-57516/bin/prlshprint
    601 ?        Ssl    0:00 /nix/store/nr1ky61nk1yv28hangdg3a9vhyy40bwv-prl-tools-26.4.1-57516/bin/prltoolsd -f
    651 ?        Sl     1:10 ./prlshprint
    652 ?        Sl     0:00 ./prltimesync
   1035 ?        Ssl    0:00 /nix/store/nr1ky61nk1yv28hangdg3a9vhyy40bwv-prl-tools-26.4.1-57516/bin/prlcc
   1142 ?        Z      0:00 [.prlcc-wrapped] <defunct>
   1711 ?        Ssl    0:00 /nix/store/nr1ky61nk1yv28hangdg3a9vhyy40bwv-prl-tools-26.4.1-57516/bin/prlcc
   1718 ?        Sl     0:00 ./prlshprof
   1947 ?        Z      0:00 [.prlcc-wrapped] <defunct>
   2895 pts/1    S+     0:00 grep -I prl
```
