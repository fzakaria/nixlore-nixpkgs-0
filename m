From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open5gs: add patch for CVE-2025-15528
Date: Mon, 02 Feb 2026 03:52:11 +0000
Message-ID: <485748.c3832758650@nixpkgs.nixlore.dev>
In-Reply-To: <485748@nixpkgs.nixlore.dev>
References: <485748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485748#issuecomment-3832758650
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream fix ([commit 98f76e98](https://github.com/open5gs/open5gs/commit/98f76e98df35cd6a35e868aa62715db7f8141ac1))  does not apply cleanly to 2.7.6 because of code differences.

```
jason@perdurabo ~/code/nixpkgs (open5gs-cve-2025-15528*) ✓
❯ λ nix build .#open5gs
❌ git+file:///home/jason/code/nixpkgs#open5gs
error: Cannot build '/nix/store/wlaw5algscrmppc8hj9ian97c5mmvnls-open5gs-2.7.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/69l4r5g273s7j5plvzz3k320nr7dpa4s-open5gs-2.7.6
       Last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/g1xsk9z0v2qr6w8683x25lh96khqwn53-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/y6yj16ai29a6w5g14mdqg13hmag7lwdg-CVE-2025-15528.patch
       > patching file src/sgwc/s11-handler.c
       > Hunk #2 succeeded at 775 (offset -42 lines).
       > Hunk #3 succeeded at 815 (offset -42 lines).
       > Hunk #4 succeeded at 863 (offset -42 lines).
       > Hunk #5 succeeded at 1012 (offset -42 lines).
       > Hunk #6 succeeded at 1033 (offset -42 lines).
       > Hunk #7 succeeded at 1042 (offset -42 lines).
       > Hunk #8 FAILED at 1126.
       > Hunk #9 succeeded at 1158 (offset -43 lines).
       > Hunk #10 FAILED at 1221.
       > Hunk #11 succeeded at 1282 (offset -53 lines).
       > 2 out of 11 hunks FAILED -- saving rejects to file src/sgwc/s11-handler.c.rej
       > patching file src/sgwc/sgwc-sm.c
       > patching file src/smf/smf-sm.c
       > Hunk #1 FAILED at 1.
       > Hunk #2 succeeded at 123 (offset -4 lines).
       > 1 out of 2 hunks FAILED -- saving rejects to file src/smf/smf-sm.c.rej
       For full logs, run:
         nix log /nix/store/wlaw5algscrmppc8hj9ian97c5mmvnls-open5gs-2.7.6.drv
```
