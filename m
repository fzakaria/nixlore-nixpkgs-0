From: "dgmora" <dgmora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rtorrent: dump core
Date: Sat, 27 Dec 2025 10:35:55 +0000
Message-ID: <445186.c3693893539@nixpkgs.nixlore.dev>
In-Reply-To: <445186@nixpkgs.nixlore.dev>
References: <445186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445186#issuecomment-3693893539
X-GitHub-Login: dgmora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  I can reproduce the rtorrent chown SIGSYS even with the `@chown` change.

  Environment:
  - nixpkgs rev: 3e2499d5539c16d0d173ba53552a4ff8547f4539
  - systemd 258.2
  - libseccomp 2.6.0
  - coreutils 9.8 / glibc 2.40

  rtorrent unit has:
```
  SystemCallFilter=@chown
  SystemCallFilter=@system-service
  SystemCallFilter=~@privileged
```

  But the child `chown :rtorrent /run/rtorrent/rpc.sock` still crashes with SIGSYS. Coredump shows: ` #0 fchownat (libc.so.6 + 0x1101ce)`


  On this host, `@chown` does not effectively allow `fchownat` (it’s missing from the expanded filter). Adding it explicitly
  fixes the crash:

  ```nix
  systemd.services.rtorrent.serviceConfig.SystemCallFilter = lib.mkAfter [
    "fchownat"
  ];
```

  I also tried fchownat2 but systemd reports: System call fchownat2 is not known, ignoring.

  Latest crash log before applying the explicit allow:
```
  Dez 27 11:02:06  systemd[1]: Started rTorrent system service.
  Dez 27 11:02:07  systemd-coredump[10716]: [🡕] Process 10714 (chown) of user 993 dumped core.

                                                 Module libattr.so.1 without build-id.
                                                 Module libacl.so.1 without build-id.
                                                 Module libgmp.so.10 without build-id.
                                                 Stack trace of thread 10714:
                                                 #0  0x00007efedf1101ce fchownat (libc.so.6 + 0x1101ce)
                                                 #1  0x000055ac693b92c5 chown_files (/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/coreutils + 0x372c5)
                                                 #2  0x000055ac693b84d5 single_binary_main_chown (/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/coreutils + 0x364d5)
                                                 #3  0x000055ac6939c0e6 launch_program (/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/coreutils + 0x1a0e6)
                                                 #4  0x000055ac6939a09a main (/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/coreutils + 0x1809a)
                                                 #5  0x00007efedf02a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                 #6  0x00007efedf02a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                 #7  0x000055ac6939b605 _start (/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/coreutils + 0x19605)
                                                 ELF object binary architecture: AMD x86-64
```
