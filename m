From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: 2.1.0 -> 3.7.4
Date: Sat, 17 Oct 2026 02:12:19 +0000
Message-ID: <575069.c6228356685@nixpkgs.nixlore.dev>
In-Reply-To: <575069@nixpkgs.nixlore.dev>
References: <575069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575069#issuecomment-6228356685
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alas, segfaults on latest `master`:
```
[nix-shell:~/.cache/nixpkgs-review/pr-575069-4]$ results/pgsql-tools-x86_64-linux/bin/ossdbtoolsservice_main
Segmentation fault         (core dumped) results/pgsql-tools-x86_64-linux/bin/ossdbtoolsservice_main

[nix-shell:~/.cache/nixpkgs-review/pr-575069-4]$ gdb results/pgsql-tools-x86_64-linux/bin/ossdbtoolsservice_main
GNU gdb (GDB) 17.2
[…]
Reading symbols from results/pgsql-tools-x86_64-linux/bin/ossdbtoolsservice_main...
(No debugging symbols found in results/pgsql-tools-x86_64-linux/bin/ossdbtoolsservice_main)

(gdb) r
Starting program: /nix/store/japnj4hf928sj55wksddjb3rgcjczkfy-pgsql-tools-3.7.4/bin/ossdbtoolsservice_main
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libthread_db.so.1".
process 625995 is executing new program: /nix/store/japnj4hf928sj55wksddjb3rgcjczkfy-pgsql-tools-3.7.4/lib/pgsql-tools/ossdbtoolsservice_main

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7fe5a74 in dl_main () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2

(gdb) bt
#0  0x00007ffff7fe5a74 in dl_main () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#1  0x00007ffff7fe2630 in _dl_sysdep_start () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#2  0x00007ffff7fe3ee1 in _dl_start () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#3  0x00007ffff7fe2be8 in _start () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#4  0x0000000000000001 in ?? ()
#5  0x00007fffffffc1b0 in ?? ()
#6  0x0000000000000000 in ?? ()

(gdb)
```
