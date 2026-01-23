From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Fri, 23 Jan 2026 10:29:43 +0000
Message-ID: <483019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

   Fix buf size.
    
    While building the nix package I get the following error:
    
    gonsolo nixpkgs:nix build .#magic-vlsi
    error: Cannot build '/nix/store/hg91v7gd3xx7fq9z831xhaq8ylr4k84q-magic-vlsi-8.3.593.drv'.
           Reason: builder failed with exit code 2.
           Output paths:
             /nix/store/fa3xr6gxxghn33246d8987mbvss7zfv7-magic-vlsi-8.3.593
           Last 25 log lines:
           >   213 |     sprintf(buf, "%ld:%02ld.%ld %ld:%02ld.%ld",
           >       |                                     ^~~~~
           > runstats.c:213:18: note: directive argument in the range [-9223372036854775808, 59]
           >   213 |     sprintf(buf, "%ld:%02ld.%ld %ld:%02ld.%ld",
           >       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
           > runstats.c:213:18: note: directive argument in the range [-92233720368547, 9]
           > In file included from /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h:970,
           >                  from runstats.c:30:
           > In function 'sprintf',
           >     inlined from 'RunStatsRealTime' at runstats.c:213:5:
           > /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h:30:10: note: '__builtin___sprintf_chk' output between 14 and 116 bytes into a destination of size 50

Upstream PR: https://github.com/RTimothyEdwards/magic/pull/485

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483019
base-commit: 73e8bf73a07fdb0eda73088f370574fa6dd9eabd
