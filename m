From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 10 Aug 2025 05:05:29 +0000
Message-ID: <431820.c3172373152@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3172373152
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really fighting upstream build systems, so much as it is overwriting the effort that every one of them is doing. All the major ones already adhere to the MinGW standard, so you'd be undoing that.

But it's still not clear what your perceived benefit is. For static libraries and for Unix style shared libraries there is a reason for them to be in a standard location that the linker will find them or rpath can load them. They are read by other packages at the downstream package's configure time and build time. So tools need to be able to find them and they all know to look in the `lib/` directory for them.

DLL files are not read at configure or build time by other packages. They are not checked for symbols, nor are they searched for linkability. They are never used by anything outside of runtime. So no other tools ever need to locate them, except for the final executing binary on a Windows host. At configure or build time, the stub library needs to be located, and those are located in `lib/` already to reflect that. Moving DLL files there does nothing to make other tools able to locate the necessary files, as they are not looking for the DLL files. That's why DLLs are put into `bin/` alongside other executables. They are strictly runtime dependencies, akin to a program that calls out to `grep` on the shell and expects to find it in PATH.

> I view the symlinks as thus not only making windows work at all (since no rpath), but also doing both convensions at the same time, to basically keep everyone happy.

I don't think anyone is unhappy about the DLLs being in `bin/`, at least no one who uses them. They don't belong in `lib/` because they do not function akin to .so or .a files (for example, a DLL file cannot have ANY undefined symbols in it the way that Unix libraries can, and they are not created to be read by external tools or introspected in that manner). And with existing build systems already handling them seamlessly now, people maintaining the Linux side of packages don't need to worry about their destination unless they are maintaining a package that has a bespoke build chain (such as the one we have been using for zlib previously). Moving them for the sake of some purity view that libraries belong in `lib/` mistakes a DLL - which is a runtime executable file - as being the same as a `.so` library, which is not.

And if we introduce hooks that move the files around, that just introduces more platform specific code that doesn't really accomplish a benefit. It just becomes fragility that has a potentially negative user impact.
