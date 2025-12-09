From: "rorycl" <rorycl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Tue, 09 Dec 2025 09:45:20 +0000
Message-ID: <429486.c3631294846@nixpkgs.nixlore.dev>
In-Reply-To: <429486@nixpkgs.nixlore.dev>
References: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486#issuecomment-3631294846
X-GitHub-Login: rorycl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer : thank you for your fantastic debugging on this.

I've been using inkscape on Debian (`1.4-6`) and tried the latest AppImage. Both errored out in the same kind of way:

```
** (org.inkscape.Inkscape:174854): ERROR **: 07:59:09.409:
unhandled exception (type std::exception) in signal handler:
what: std::bad_alloc
```
Here is my kernel log:
```
[29061.493330] __vm_enough_memory: pid: 174854, comm: inkscape, bytes: 193273532416 not enough memory for the allocation
[29061.493336] __vm_enough_memory: pid: 174854, comm: inkscape, bytes: 193273544704 not enough memory for the allocation
[29061.493339] __vm_enough_memory: pid: 174854, comm: inkscape, bytes: 193273663488 not enough memory for the allocation
[29061.493375] __vm_enough_memory: pid: 174854, comm: inkscape, bytes: 193273532416 not enough memory for the allocation
[29061.508419] traps: inkscape[174854] trap int3 ip:7f775df0ea77 sp:7ffe6629c6a0 error:0 in libglib-2.0.so.0.8400.4[66a77,7f775dec7000+a1000]
```

Removing `recently-used.xbel` resolved the problem.

I was able to open the file that inkscape crashed with so that was not the root cause. Unfortunately I deleted the `.xbel` file but the entry in that on crashing is buggy and should be resolved.
