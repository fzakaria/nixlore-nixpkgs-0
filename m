From: "LeateWonceslace" <LeateWonceslace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam missing Library: Persists through NixOS re-installation.
Date: Wed, 29 Apr 2026 23:32:46 +0000
Message-ID: <514891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514891
X-GitHub-Login: LeateWonceslace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I do not know the proper etiquette for bug reports on Github. I have never needed to reach out like this before.
I have found what appears to be an impossible problem. Yesterday, I was on Unstable and updated my system by deleting my flake.lock and running rebuild. I attempted to launch Steam at which point my system hung. I was unable to perform any inputs and could not change my frame buffer. I forced a power off and tried again. Steam threw an error. I then tried to roll back several times, including from the boot menu and by re-building using a backup of my flake.lock. The same problem persisted. I then backed up my home directory and re-installed NixOS, using the Stable branch, overwriting all data on my installation drive. I restored my home directory, omitting my Steam folder. I restored part of my build from my flake and modules, keeping configuration.nix untouched. Afterwards, I performed a rebuild while still on the Stable channel to install steam. I tested it and the problem has somehow persisted.
Currently, my User specifications, Essential Gui applications, Terminal Programs, and Games Modules are included in the build. Nix appears to take a long time in building my system. I have also just moved back over to the unstable branch, since going to Stable did not fix my problem.
Previously I was on Cinnamon, but am currently on Plasma. A Notification from plasma supplied me the following information:

`/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 (part of Steam) has encountered a fatal error and was closed. `

There was also a button to show more details, which revealed this:

```
           PID: 11821 (ld-linux.so.2)
           UID: 1000 (admin_0)
           GID: 100 (users)
        Signal: 7 (BUS)
     Timestamp: Wed 2026-04-29 19:03:10 EDT (3min 22s ago)
  Command Line: /nix/store/32svam9sl1kzylcd2p7yyqf6paamn1nh-glibc-multi-2.42-61/lib/32/ld-linux.so.2 --verify /home/admin_0/.local/share/Steam/ubuntu12_32/steamui.so
    Executable: /nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-steam@45a194d0e19948cbb020dd8f8579d261.service
          Unit: user@1000.service
     User Unit: app-steam@45a194d0e19948cbb020dd8f8579d261.service
         Slice: user-1000.slice
     Owner UID: 1000 (admin_0)
       Boot ID: 9e9978d9cf4142508a897a4a5df24869
    Machine ID: 967156d1900e40b98519731207a89d22
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.ld-linux\x2eso\x2e2.1000.9e9978d9cf4142508a897a4a5df24869.11821.1777503790000000.zst (present)
  Size on Disk: 19.6K
       Message: Process 11821 (ld-linux.so.2) of user 1000 dumped core.
                
                Stack trace of thread 11821:
                #0  0x00000000f3b74997 memset (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x25997)
                #1  0x00000000f3b5798d _dl_map_object_from_fd (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x898d)
                #2  0x00000000f3b593a8 _dl_map_new_object (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0xa3a8)
                #3  0x00000000f3b6c8d6 map_doit (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x1d8d6)
                #4  0x00000000f3b515c5 _dl_catch_exception (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x25c5)
                #5  0x00000000f3b516f5 _dl_catch_error (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x26f5)
                #6  0x00000000f3b715f2 dl_main (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x225f2)
                #7  0x00000000f3b6c0c1 _dl_sysdep_start (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x1d0c1)
                #8  0x00000000f3b6d9a1 _dl_start (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x1e9a1)
                #9  0x00000000f3b6c7ab _start (/nix/store/5y5cwf866a2557qrpz2aff998kwc0ysp-glibc-2.42-61/lib/ld-linux.so.2 + 0x1d7ab)
                ELF object binary architecture: Intel 80386
```
The same dialogue also directed me here. I am currently following advice I found on Reddit to repeatedly re-install and verify the files and am about to check if there is something related to Steam hidden in my Home folder that made it through the re-installation. However, I have begun to suspect that the problem is beyond me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514891
