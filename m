From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sat, 06 Jun 2026 23:57:02 +0000
Message-ID: <522847.c4640834987@nixpkgs.nixlore.dev>
In-Reply-To: <522847@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#issuecomment-4640834987
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @zinzilulo If you have free time, would you be able to help me with something? I'm trying to get `gprbuild` running on darwin with the newly fixed gnat compiler. Specifically, the `gnatPackages.gprbuild-boot` package doesn't seem to run correctly. Sometimes it infinitely hangs, other times it crashes with errors like this:
> >
> > ```
> > GPRBUILD Pro 18.0w (19940713) (arm64-apple-darwin)
> > Copyright (C) 2004-2016, AdaCore
> >  6 lines: No errors
> > TMPDIR = "/private/tmp/nix-shell.TFymLc/GPR.52924"
> > /nix/store/76pn62nrgg9v4kgj5hi8v9kv73w13v85-gprbuild-boot-25.0.0/bin/gprconfig --batch -o /private/tmp/nix-shell.TFymLc/GPR.52924/GNAT-TEMP-000001.TMP --target=arm-darwin --fallback-targets --config=ada,,,,
> > 
> > raised STORAGE_ERROR : stack overflow
> > Checking configuration /private/tmp/nix-shell.TFymLc/GPR.52924/GNAT-TEMP-000001.TMP
> > 
> > ==============Messages for file: /private/tmp/nix-shell.TFymLc/GPR.52924/GNAT-TEMP-000001.TMP
> >      1.
> >         |
> >         >>> "project" expected
> > 
> >  6 lines: 1 error
> > gprbuild: processing of configuration project "/private/tmp/nix-shell.TFymLc/GPR.52924/GNAT-TEMP-000001.TMP" failed
> > ```
> >
> > This error came from me patching out the `2> /dev/null` in the gnatbuild calls in the configure script of `gnat15Packages.xmlada`, and then running it. It seems that something is wrong with the compiler, but it correctly builds and runs `ghdl-llvm` on the same platform, albeit with some linker warnings at runtime:
> >
> > ```
> > <snip>
> > ld: warning: object file (/nix/store/ig6x6w9nxldaj3rzd56mm6mfx2qw0590-ghdl-llvm-6.0.0/lib/ghdl/ieee/v93/numeric_std.o) was built for newer macOS version (15.0) than being linked (14.0)
> > <snip>
> > ld: warning: could not create compact unwind for _grt__avhpi__indexed_names_by_index: does not use standard frame
> > <snip>
> > ```
> >
> > Do you have any thoughts, do you think this might be related to the requirement that we build gnat with `apple-sdk_15`, or is it maybe something else?
>
> Hi, I was looking into this earlier, unfortunely I don’t currently have the time to debug it properly. But here is my speculation:
>
> - Both the hanging issue and the `STORAGE_ERROR : stack overflow` appear to originate from `gprconfig`, which is provided by the `gprbuild-boot` package.
> - From the crash trace, it looks like it fails in the compiler enumeration logic:
>
> ```text id="7p2f9v"
> * thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=2, address=0x16fdfdae0)
>   * frame #0: ...
>     frame #1: gprconfig`gpr__knowledge__foreach_language_runtime
>     frame #2: gprconfig`gpr__knowledge__foreach_compiler_in_dir
>     frame #3: gprconfig`gpr__knowledge__foreach_compiler_in_path
>     frame #4: gprconfig`_ada_gprconfig__main
>     frame #5: gprconfig`main
>     frame #6: dyld`start
> ```
>
> This suggests the issue is in `gprconfig` compiler detection, not in the build or linking phase. It may be iterating over invalid or unexpected compiler entries and corrupting internal state, likely due to mismatched knowledge base / metadata.
>
> There’s also a Nix patch in this PR that looks a bit fragile to me:
>
> ```xml id="q3m8kt"
> <variable name="gnat_unwrapped">
>   <external>readlink -n ${PATH}/../nix-support/gprconfig-gnat-unwrapped</external>
> </variable>
> ```
>
> If that path resolution is off, it could break compiler discovery and lead to this kind of failure, which could be a contributing factor.
>
> The linker warnings are generally harmless (to my experience). It could be due to the usage of a newer SDK, but doesn’t seem to be the offending factor.
>
> I think this is less likely a regression from this PR. I’m happy to help dig deeper later if needed, but this probably belongs to #521558.

Ah, thank you so much! This really helps me. I should be able to use this to see if it fixes things. I have ideas about how I can fix it. Thank you so much!
