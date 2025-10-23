From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Thu, 23 Oct 2025 17:55:03 +0000
Message-ID: <443122.c3438374935@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3438374935
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in no way opposed to a hook for most of what occurs here, but this argument makes no sense to me. You're not paying a compositionality price here. `buildKernelModule` is as composable as `stdenv.mkDerivation` or `stdenvNoCC.mkDerivation`, due to using `lib.extendMkDerivation`. You're right to point out that those build helpers aren't easy to compose, but you're paying nothing extra beyond their essential nature.
> 
> All that's happened is changing the defaults in a way that makes sense for building a kernel module. That's it.
> 
> Am I missing something? It seems a tempest in a tea kettle to focus on composition when most of what's going on is shifting of defaults so that we have uniformity with how kernel module derivations are expressed in Nixpkgs.

Yes, I do think that composability is a significant issue here. It’s true that this hook is only adding defaults and transforming its arguments a bit, but that is ultimately *all* custom build functions do. The problem is that you can only ever have one of them.

Let’s take the example of a kernel module that has some code in Rust. I’m guessing that the Rust in Linux build system setup is kinda weird and bespoke, so that might not be the best example, but let’s set that aside just to illustrate my point and imagine a situation where you have a genuine Cargo package involved in the build – perhaps as a build tool rather than runtime code (handling `pkgsBuildBuild` vs. `nativeBuildInputs` cases being another case builder functions don’t handle well).

Rust, sadly, uses a standalone `rustPlatform.buildRustPackage` builder function despite @alyssais’s desire to get rid of it. You can’t call both `buildKernelModule` and `rustPlatform.buildRustPackage`, so you’re out of luck – two functions trying to make your life more convenient has meant that you can’t benefit from their combination. Now, in practice, of course, you could just add `rustPlatform.cargoSetupHook`, but that’s precisely my point about composition – because hooks compose, Rust offering a hook means that it plays nicely with others, and conversely, the ways in which using the build helper differs from just adding the hook causes pain once you do need that composition.

Python, on the other hand, has only a builder and no hook (as does Go, IIRC), which causes a ton of pain with packages that are only partly written in Python. I suggest avoiding imagining a kernel module that is partially written in Python for your own sanity, but there would truly be no way to combine the two like this, whereas if they were both hooks there would be no obstacle other than basic morality.

So, yes, in a world where `buildKernelModule` is the *only* build helper and everything else is a hook, it would have no disadvantages in terms of composition over `stdenv.mkDerivation`. But this is precisely what not composing looks like – things are only fine when there’s only one choice! As soon as you introduce another build helper, you can run into cases where you want both of them but can’t have them. That’s why we should ideally *only* have `stdenv.mkDerivation`, with everything else being a composable hook on top.

`lib.extendMkDerivation` is a great improvement to ensure that features like `finalAttrs` work with our builder functions, but it doesn’t solve their fundamental problems, and we should avoid introducing more when we can. Build functions are primarily suitable for very tightly‐scoped use‐cases, like helpers to build multiple versions or variants of one specific package (and even there you could run into composition issues if, say, your U‐Boot fork happens to include some Rust…).

(`stdenvNoCC.mkDerivation` doesn’t quite have this issue, because `stdenv.mkDerivation` is a strict superset. A build where you want to mix GCC and Clang does run into this, though – you can’t have both `gccStdenv.mkDerivation` and `clangStdenv.mkDerivation` at once, so one of them has to “win” and the other wrapped compiler added as a build input. That’s why there is also a long‐term desire to make `stdenvNoCC` the default and explicitly pull in compiler toolchains via build inputs and hooks.)

> So in the interest of getting our kernel module maintenance status sorted out, can we stop bikeshedding this one? I also welcome any bid to refactor this into a hook, I am not doing so because I am not much familiar with hooks and builder functions are more approachable :P

I’d like to see improvements here, but I don’t think it’s fair to call the feedback here bikeshedding – it’s a fundamental question of structure and multiple active kernel maintainers have commented saying that they don’t think this is the right approach to go for. Making sure we get the structure right and don’t regress on things like composability is what code review is for.

We have [some documentation](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs.makeSetupHook) on how to write setup hooks in the Nixpkgs manual.

> However when I look at the current state of kernel modules on Nixpkgs, I see they are ignored by updater bots (like r-ryantm), just because they have `kernel.version` in their `version` or `name` attribute.

Yes, this should certainly be fixed. `pname = kernel.moduleName "rtl8821cu";` is one option for that, or the package set using `lib.appendToName` or similar as @K900 suggested. It’s also an option to just not include the kernel version in the package name – it already doesn’t encode other things that are potentially relevant to the build of the module, like the kernel configuration. (Though I do agree it can be nice to see at a glance what kernel version it’s for from the store path.)

> But potentially kernel team can set more reasonable defaults just by updating one file later. I also see builder functions as more composable and stronger than a hook (especially as we are doing this via `lib.extendMkDerivation`, just like @philiptaron mentioned).
> 
> I would also like to mention that kernel modules are generally written in C and follow the same structure, so we likely won't encounter any packaging difficulties in now and the foreseeable future. Kernel community move a lot slower.

They’re strictly less composable, for the reasons I gave. It’s true that they’re stronger – can do things hooks cannot – but that’s precisely what makes them less composable.

I think the right thing here would be something like `nativeBuildInputs = [ kernel.moduleKbuildHook ];`. It can propagate the dependencies used by Kbuild, enable parallel building by default (in the same way our CMake and Meson hooks already do), and disable PIC. It could even error out if the `pname`/`version` are set wrongly to ensure that `kernel.moduleName` is used consistently. The kernel version and `meta.platforms` would be the only boilerplate left; the former could be done in the scope as @K900 suggested if it’s considered too onerous to write a short helper name even if it can be enforced by the hook, and although `meta.platforms = lib.platforms.linux;` doesn’t seem too burdensome to add, `lib.addMetaAttrs` could handle that too if we *really* want. (But I’d favour something low‐magic – one `platforms` line and one `pname` helper seems perefctly fine to me.)

I believe we do already have some existing kernel modules with unconventional build systems – IIRC ZFS is one of them. Rust is also relevant, although it seems like we do just pass along an unwrapped Rust compiler and presumably Kbuild works it out. But every non‐composable builder function doesn’t cause any issues at first, until one day it does :) They’re a general problem, not specific to kernel modules.
