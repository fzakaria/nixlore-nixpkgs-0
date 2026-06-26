From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.10.5 -> 1.11.0
Date: Fri, 26 Jun 2026 21:59:13 +0000
Message-ID: <531076.c4813712927@nixpkgs.nixlore.dev>
In-Reply-To: <531076@nixpkgs.nixlore.dev>
References: <531076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531076#issuecomment-4813712927
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this update appears to have broken my ZFS replication via syncoid with the following error:

```
Process 20428 (pv) of user 994 dumped core.

                                                 Module pv without build-id.
                                                 Stack trace of thread 20428:
                                                 #0  0x00007fcf473adaeb setitimer (libc.so.6 + 0xe2aeb)
                                                 #1  0x0000640de1be74a8 pv_transfer (pv + 0x174a8)
                                                 #2  0x0000640de1be15af pv_main_loop (pv + 0x115af)
                                                 #3  0x0000640de1bd5236 main (pv + 0x5236)
                                                 #4  0x00007fcf472f6285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                 #5  0x00007fcf472f6338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                 #6  0x0000640de1bd5b85 _start (pv + 0x5b85)
                                                 ELF object binary architecture: AMD x86-6
```

Not sure what could have caused the error as this didn't fundamentally change how `pv` is built
