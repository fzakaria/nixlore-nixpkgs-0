From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Fri, 13 Feb 2026 07:54:56 +0000
Message-ID: <490000.c3895458970@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-3895458970
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is incorrect. In many cases, merely correcting the dynamic linker interpreter path is sufficient to allow a cross compiled binary to execute on NixOS. Here, I'll prove it:

```
$ zig build-exe hello.zig -target x86_64-linux-gnu -lc -dynamic
$ file hello
hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, with debug_info, not stripped
$ ./hello
exec: Failed to execute process './hello': The file exists and is executable. Check the interpreter or linker?
$ readelf -p .interp $(which env)

String dump of section '.interp':
  [     0]  /nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/ld-linux-x86-64.so.2
$ zig build-exe hello.zig -target x86_64-linux-gnu -lc  --dynamic-linker /nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/ld-linux-x86-64.so.2
$ file hello
hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/ld-linux-x86-64.so.2, with debug_info, not stripped
$ ./hello
Hello, World!
```

----

Allow me to make the case more plainly:

Executable files on Linux come in two flavors:

* shebangs - interpreter in the first textual line of the file after `#!`
* ELF files - interpreter in the `.interp` section of the ELF header

When you execute a file with +x permissions on Linux, it doesn't matter how an executable is implemented - as an ELF file, or as a text file with shebang line. The only difference is how the kernel looks up the interpreter path.

Now, on NixOS, we have the `/usr/bin/env` symlink for the shebang case. This sets a precedent. Scripts are intended to work without editing the shebang line to point somewhere in `/nix/store/...`.

ELF files are not meaningfully different - they just have the interpreter path in the ELF header. Why, then, do we need to edit the interpreter? Just make the standard dynamic linker path a symlink like we already do for `/usr/bin/env`!
