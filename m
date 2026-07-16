From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: disable tests on 32-bit to fix build
Date: Thu, 16 Jul 2026 13:20:52 +0000
Message-ID: <542559.c4992361276@nixpkgs.nixlore.dev>
In-Reply-To: <542559@nixpkgs.nixlore.dev>
References: <542559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542559#issuecomment-4992361276
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting `package = pkgs.pkgsi686Linux.dovecot;` in `nixos/tests/dovecot.nix` and running the test, but it gave this error. I'm not sure what to make of it.

```
machine # [   27.821631] (sd-parse-elf)[816]: Could not parse number of program headers from core file: invalid `Elf' handle
machine # [   27.870496] systemd-coredump[787]: Process 772 (dovecot) of user 0 dumped core.
machine #
machine # Module /zmws9r5k4mrdzjf2kf1xgys5h6jj7j0q-dovecot-2.4.4/bin/dovecot without build-id.
machine # Module /zmws9r5k4mrdzjf2kf1xgys5h6jj7j0q-dovecot-2.4.4/bin/dovecot
machine # Stack trace of thread 772:
machine # #0  0x00000000f7b3d9d9 n/a (/h4bsh2w2i31ji0yl6gw1cjmkvawqf35j-glibc-2.42-67/lib/ld-linux.so.2 + 0x229d9)
machine # #1  0x00000000ffc10ae1 n/a (n/a + 0x0)
machine # ELF object binary architecture: Intel 80386
machine #
machine # [   27.884204] systemd[1]: dovecot.service: Main process exited, code=dumped, status=31/SYS
machine # [   28.094463] systemd[1]: dovecot.service: Failed with result 'core-dump'.
machine # [   28.096975] systemd[1]: Failed to start Dovecot IMAP/POP3 server.
```
