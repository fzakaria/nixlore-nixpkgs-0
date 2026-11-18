From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:55:58 +0000
Message-ID: <560397.c6991391429@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-6991391429
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is dumping due to a SIGSYS. It seems like it might be an upstream problem, not ours. I'll disable it in my own personal server for now.

For the sake of the report, here is the stacktrace:
```
Signal: 31 (SYS)
[...]
Stack trace of thread 5634:
                #0  0x00007fb640d2d74b pkey_alloc (libc.so.6 + 0x12d74b)
                #1  0x00007fb64aaacc7f n/a (libcef.so + 0x9aacc7f)
                #2  0x00007fb647ea91ba n/a (libcef.so + 0x6ea91ba)
                #3  0x00007fb647ea75da n/a (libcef.so + 0x6ea75da)
                #4  0x00007fb647ea78f3 n/a (libcef.so + 0x6ea78f3)
                #5  0x00007fb643dcc798 n/a (libcef.so + 0x2dcc798)
                #6  0x00007fb643db3577 n/a (libcef.so + 0x2db3577)
                #7  0x00007fb643ce86a4 cef_execute_process (libcef.so + 0x2ce86a4)
                #8  0x000056c67fce10c2 n/a (jcef_helper + 0x2a0c2)
                #9  0x000056c67fcd5c6c main (jcef_helper + 0x1ec6c)
                #10 0x00007fb640c2b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #11 0x00007fb640c2b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #12 0x000056c67fcd6215 _start (jcef_helper + 0x1f215)
                ELF object binary architecture: AMD x86-64
```
