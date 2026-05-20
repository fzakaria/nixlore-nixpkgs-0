From: "cascornelissen" <cascornelissen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Wed, 20 May 2026 20:49:19 +0000
Message-ID: <520383.c4502520856@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4502520856
X-GitHub-Login: cascornelissen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issue with `opencode-1.14.48` on WSL2. `strace` shows SIGSEGV during dynamic linking, right after loading glibc 2.42's `libc`/`libpthread`/`libdl`/`libm`:

```
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x6510e40} ---
```
