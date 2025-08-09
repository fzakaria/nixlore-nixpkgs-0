From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 09 Aug 2025 16:12:17 +0000
Message-ID: <431820.c3171889480@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3171889480
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is the benefit you see to it?
> 
> So if we were _just_ producing packages for Windows, I would agree with you --- let's just do it the MinGW way. Done! But Nixpkgs will continue to produce packages for Unix of course. It will be, as far as I know, one of the only package sets to produce packages for both Windows and Unix.
> 
> Because neither one of those is going away, I want to be very careful to avoid platform-specific special cases we can get away with avoiding. The original issue outlines, with the example of conditional locations, and conditional sets of outputs, the special cases that would be avoided. I think that is very good --- it means we will piss off the vast majority of current Nixpkgs users/contributors who don't care about Windows a lot less.
> 

But in order to do as you propose you would need to introduce significant logic to Nixpkgs, as the upstream builds for most tools do not currently follow the outline you propose.

Zlib, the topic of the preceding PR, does not use any standard build tools. Building for Windows uses a static `Makefile.gcc` that hard codes things like the compiler (`gcc` only) and the install paths ([shared library in bindir](https://github.com/madler/zlib/blob/develop/win32/Makefile.gcc#L131), for instance). This is used without issue throughout our MinGW target builds. However, when Windows on Arm toolkits were introduced they are currently build with clang instead of gcc. Rather than introduce a `Makefile.clang` to upstream, the original PR opted to move all Windows builds to using the Unix toolchain which already had support for a configurable compiler.

However, the Unix toolkit follows Unix conventions and puts the DLL into `lib/`. Thus, temporarily, that PR makes the suggestion of moving the DLL file into `bin/` while a more standard system is found.

Looking at the upstream repository, there is an existing [CMake build system](https://github.com/madler/zlib/blob/develop/CMakeLists.txt) although currently we don't use it in Nixpkgs. We use the hand rolled [configure](https://github.com/madler/zlib/blob/develop/configure) script instead. As that configure script is not autotools based, it does not benefit from autotools's default handling.

I wonder if the upstream PR would be better served if it moved the whole build toolchain to the CMake toolkit instead of modifying the Unix-specific `configure` to handle Windows. That should undo the need for the Windows-specific move steps post-build but should still allow the correct configuration.

> > How do you anticipate effecting this deviation?
> 
> The various setup hooks and whatnot already pass `--bindir=...`, `--libdir=...` etc. for sake of multiple outputs. My hope is such stuff will work this way, long term, for this problem too.
> 

Currently, they do not. [Autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.67/html_node/Installation-Directory-Variables.html) has no distinction between a `sharedlibdir` and `staticlibdir`. DLL files are executable files and get put into `bindir` while the stubs and full static files live in `lib`. CMake also puts DLL files into the RUNTIME directory while static files and all Unix libraries go into the LIBRARY.

Both of these tools used to put DLL files into the `lib/` folder, but they actively moved away from that with MinGW targets. The vast majority of our libraries do not need to care about this, because they use standard build scripts like these which already know where MinGW wants its files.

> When build systems choose to support the MinGW way by simply having an "on Windows install shared libraries in the bin dir" special case, we're a bit out of luck, spending effort undoing that special case. However, if build systems instead have a separate `sharedlibdir` and `staticlibdir`, (with just the defaulting value for `sharedlibdir` being platform-specific), then we are in luck.
> 

The two big ones I mention above do not have that distinction. For Rust and Golang as well, I believe they also follow the MinGW convention. So you're talking about undoing what basically every build system intentionally moved to over the past 10-15 years.

> Move-to-output hacks (which can be done across-the-board, not per-package) can be a fine short-term solution, but ultimately I would want to work with CMake, Meson, etc. to have their architecture be like the previous paragraph --- and from their vantage point, I would say even if you don't care about nixpkgs specifically, confining platform-conditional logic to the default-value-providing code path, rather than the main code paths, is just better software engineering practice.

They already moved their defaults to mimic the MinGW standards. Your proposal is that Nixpkgs undo those defaults.
