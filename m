From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Where should DLLs be installed?
Date: Thu, 07 Aug 2025 18:54:31 +0000
Message-ID: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standard practice for Linux and MacOS is to install things like this:

- Executables: `${!outputBin}/bin`
- Dynamically-linked shared libraries: `${!outputLib}/lib`
- Statically-linked libraries: `${!outputDev}/lib`

(We strive to only build one of static or dynamic libs. Other distros will build both at once, and put the static ones in the equivalent of the dev output. Nixpkgs usually continues to put them in `${!outputLib}`, but it is debatable whether that is a good idea.)

Standard practice for MinGW is

- Executables: `${!outputBin}/bin`
- Dynamically-linked shared libraries: `${!outputBin}/bin`
- Statically-linked stub libraries: `${!outputDev}/lib`

The standard practice for MinGW is because Windows has nothing like RPATH: all DLLS must be in the same directories as the executable that uses them. When there is nothing like the store, and the packages all combine to populate a single FHS tree, this just works.

With Nix however, we will have multiple store objects, and so no matter what, we need to symlink DLLs from dependencies into the `win-dll-link` directory.

A question is, if we're already doing some symlinks, should we do more symlinks?

Long ago, I decided that putting DLLs in `${!outputBin}/bin` would wreck havoc on the rest of Nixpkgs:

1. Firstly, this is true when we have separate `bin` and `out` (or `out` and `lib`) outputs: if the binaries and libraries are going in the same output, then what will go in the output? We would probably need to make the set of outputs conditional the platform, which is the sort of extra conditional that tends to propogate headaches downstream.

2. Secondly, even where is only one output, tons of scripts will assume `${!outputLib}/lib` (or worse `$out/lib`) is where the dynamic libraries, that must be kept around at run-time, will live. It would be very disruptive to break this assumption, and then have to update all these scripts with a new layer of indirection.

Conversely, things like [MSYS2 Packages](https://packages.msys2.org/packages/) *only* support building for Windows, regardless of what they pick, they don't face these issues --- there is no platform specificity because they don't care about both Windows and non-Windows.

Based on that, and based the fact that we needed to do symlinks anyways, I decided we should break with the MinGW convention and instead do this:

- Executables: `${!outputBin}/bin`
- Dynamically-linked shared libraries: `${!outputLib}/lib`
- Symlinks to dynamically-linked shared libraries: `${!outputBin}/bin` -> `${!outputLib}/lib`
- Statically-linked stub libraries: `${!outputDev}/lib`

Now, the DLLs canonical location is just like it is on Linux and macOS, reducing complexity and making portable packaging easier and less error prone, hooray! The only difference from Unix is that we have these symlinks to make up for the lack of RPATH, which ensure that the DLLS (via symlink) are *also* found in the locations that the MinGW ecosystem expects. And since symlinks are pretty new on Windows, I think very few things care whether its a *real* library in `${!outputBin}/bin` or just a symlinked one.

I thought this was a good plan and everything was done. Well, almost. The putting of the stub libraries in `${!outputDev}/lib` was never properly implemented, which meant that the development-only stubs were getting mixed with the final artifact DLLs (no good) and bloating runtime closures. But that is not a problem in the design, that is just a problem in the execution. (Unless having two separate `..../lib` dirs will cause other problems.)

However @greg-hellings in #366922 and #428871 is claiming that this is *not* a good plan. I should let him move his own points over here, rather than try to restate them. A PR doing a bunch of other (good!) changes to zlib in particular is not the right place to debate the general policy, so I am opening this issue instead so we can finally settle it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431820
