From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Fri, 08 Aug 2025 01:27:03 +0000
Message-ID: <431820.c3166292491@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3166292491
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With Nix however, we will have multiple store objects, and so no matter what, we need to symlink DLLs from dependencies into the `win-dll-link` directory.
>
> A question is, if we're already doing some symlinks, should we do more symlinks?

Since no one is really running these files in situ, it seems like doing the symlinking into the final target directory is already more than is actually necessary. However, as someone who regularly distributes binaries based on our MinGW toolchain I must say that it is super handy (I can just create a tar of the `result` symlink's contents and tell tar to dereference the symlinks). Unless I'm completely wrong, it doesn't seem like the real target user is someone who is on a NixOS system but rather a person creating an artifact that they can distribute to Windows users.

> I thought this was a good plan and everything was done. Well, almost. The putting of the stub libraries in `${!outputDev}/lib` was never properly implemented, which meant that the development-only stubs were getting mixed with the final artifact DLLs (no good) and bloating runtime closures. But that is not a problem in the design, that is just a problem in the execution. (Unless having two separate `..../lib` dirs will cause other problems.)
>

By no means do I have every MinGW/ucrt/ucrtAarch64 target installed, but here's a quick snapshot of where they currently keep their DLL files, for the ones I'm leveraging. Of these, currently 770 DLL files are under a `bin/` directory while only 15 of them are located in a `lib/` directory. This is likely because autotools and CMake both follow the Windows/MinGW convention of treating DLL files as an executable.

https://github.com/user-attachments/assets/dc92db0d-1d75-4b40-823a-7516b82072b2

And taking a major package, here's where the MinGW version of Python 3.11 puts its resulting files. Noting, of course, that it treats DLLs as executables and goes so far as to set the `+x` flag on them. This is pretty consistent, as all DLLs that I have dealt with also carry the executable flag.

https://github.com/user-attachments/assets/61a39289-8a21-4ca2-ba7e-7d379b45ca86

> However [@greg-hellings](https://github.com/greg-hellings) in [#366922](https://github.com/NixOS/nixpkgs/pull/366922) and [#428871](https://github.com/NixOS/nixpkgs/pull/428871) is claiming that this is _not_ a good plan. I should let him move his own points over here, rather than try to restate them. A PR doing a bunch of other (good!) changes to zlib in particular is not the right place to debate the general policy, so I am opening this issue instead so we can finally settle it.

More than either particular side of this, I mostly would love for it to be written up somewhere officially as the Nixpkgs policy. If it's not, I know I'm just going to be answering the same questions on each PR. My preference is to not buck the trend of MinGW which has also been adopted by the major build frameworks. It would be a lot of post-build shifting around. And especially for files that are not really intended to be consumed inside of a Nix environment in the first place, it doesn't seem like it's worth the hassle to re-shift everything that comes out of the build tools. I remember back in the early Fedora MinGW packaging days we had to manually relocate all the DLL files to `bin/` after the install, because those tools did not yet put the libraries there. It became an effort to upstream fixes that handled it in the build tool chain. I don't know if any of those tools look for the presence of a dependent DLL at compile time - I haven't observed that behavior as they mostly care only about the stub library and leave runtime dependencies alone, so I doubt it.
