From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Sun, 26 Apr 2026 17:46:11 +0000
Message-ID: <513348.c4322623199@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4322623199
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Run groff with the `-V` option to display the command pipe that groff is using to render the manpage and then timing each command in the pipe individually.

```
$ groff -V
troff -Tps | grops
```
 
>     * Check whether `preconv` is linked to uchardet: `ldd $(which preconv)`

```
$ ldd $(which preconv)
        linux-vdso.so.1 (0x00007c0b215d3000)
        libstdc++.so.6 => /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007c0b21200000)
        libm.so.6 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6 (0x00007c0b214c5000)
        libgcc_s.so.1 => /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007c0b21498000)
        libc.so.6 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6 (0x00007c0b20e00000)
        /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/ld-linux-x86-64.so.2 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib64/ld-linux-x86-64.so.2 (0x00007c0b215d5000)
```

>     * Are there any groff related variables in your environment, e.g. `env | grep GROFF`

```
$ env | grep GROFF
# nothing
```
