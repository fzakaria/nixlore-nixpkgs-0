From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.2.0 -> 7.2.2
Date: Tue, 23 Sep 2025 12:36:19 +0000
Message-ID: <445421.c3323834580@nixpkgs.nixlore.dev>
In-Reply-To: <445421@nixpkgs.nixlore.dev>
References: <445421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445421#issuecomment-3323834580
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the nixos tests (via `nix-build -A nixosTests.virtualbox`) and something failed. But I checked out `master` and did the same and got the same result, so pretty sure it's not something I've changed here. Attached the logs anyway.

logs from this PR
[virtualbox-tests-445421.log](https://github.com/user-attachments/files/22494021/virtualbox-tests-445421.log)
```log
$ tail virtualbox-tests-445421.log
[    2.626280] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
[    2.627742] RBP: 00007ffe52d81a80 R08: 0000000000000000 R09: 0000000000000000
[    2.629230] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[    2.630810] R13: 0000000000000001 R14: 00007f65659fa680 R15: 00007f65659fbfc0
[    2.632299]  </TASK>
[    2.633975] Kernel Offset: 0x3a400000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    2.636052] Rebooting in 1 seconds..
[2025-09-23T12:22:26Z INFO  virtiofsd] Client disconnected, shutting down
[2025-09-23T12:22:26Z INFO  virtiofsd] Client disconnected, shutting down
Virtual machine didn't produce an exit code.
```
logs from `master`
[virtualbox-tests-master.log](https://github.com/user-attachments/files/22494019/virtualbox-tests-master.log)
```log
$ tail virtualbox-tests-master.log
[    2.252749] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
[    2.254291] RBP: 00007ffecc21a7f0 R08: 0000000000000000 R09: 0000000000000000
[    2.255821] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[    2.257353] R13: 0000000000000001 R14: 00007f499adfa680 R15: 00007f499adfbfc0
[    2.258920]  </TASK>
[    2.262439] Kernel Offset: 0x25800000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    2.264749] Rebooting in 1 seconds..
[2025-09-23T12:27:04Z INFO  virtiofsd] Client disconnected, shutting down
[2025-09-23T12:27:04Z INFO  virtiofsd] Client disconnected, shutting down
Virtual machine didn't produce an exit code.

```
