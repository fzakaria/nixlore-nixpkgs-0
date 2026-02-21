From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Sat, 21 Feb 2026 03:27:50 +0000
Message-ID: <490000.c3938067642@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-3938067642
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it really is that simple. Pick a binary downloaded from the Internet and let's examine it together. Here, I'll start:

https://github.com/bytecodealliance/wasmtime/releases

```
$ ./wasmtime --version
exec: Failed to execute process './wasmtime': The file exists and is executable. Check the interpreter or linker?
$ readelf -p .interp (which env)

String dump of section '.interp':
  [     0]  /nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/ld-linux-x86-64.so.2
$ patchelf --set-interpreter /nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/ld-linux-x86-64.so.2 ./wasmtime
$ ./wasmtime --version
wasmtime 41.0.3 (db1c043b5 2026-02-04)
```

It's exactly the same as if I downloaded a shell script which had `#!/usr/bin/env` in the shebang line, but the `/usr/bin/env` symlink didn't exist.

There's a reason it's called the *interpreter* in the ELF file.

----

I haven't looked at https://github.com/NixOS/nixpkgs/pull/438621 yet but I'm happy to help out when I have time.
