From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Tue, 06 Oct 2026 23:20:59 +0000
Message-ID: <570322.c6027244767@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6027244767
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn thanks for reverting and for spelling out what a reland needs to show. I ran the before/after diffoscope comparison for the "Remove the Lua input" list and also went through why each input was added.

On x86_64-linux, dropping Lua leaves the output unchanged for everything except `lutris`. A few packages are the Chesterton's fence case you described, though, so I agree with @mrcjkb that this shouldn't go back in as one treewide PR. There's a proposal at the end.

**Disclosure:** I used Claude Code (Claude Opus 5.5) to write the comparison scripts, run the builds, and read through upstream build files and git history. The identical/different results come from diffoscope, not from the model, and I've reviewed the scripts and the diffoscope reports.

### How I compared

- "Before" is master at a140c9614b8d, which includes the revert. "After" is #570393 reapplied, plus the same kind of drop for alephone, fsuae, pktgen, the-powder-toy, and wordgrinder, which it didn't touch.
- In a build on x86_64-linux, I copied the after output, replaced its own store hash with the before hash (same length, so file offsets don't move), and ran `diffoscope --exclude-directory-metadata=yes`. Wrapper paths that only change because of that hash, like the lutris FHS rootfs, get the same treatment. Any closure path left unmatched counts as a real change.
- When a package still differed, I rebuilt the before derivation with a dummy environment variable and compared the two before builds the same way. That separates build nondeterminism from changes caused by the drop.
- pktgen and fsuae fail to build on master right now for reasons unrelated to Lua, so both sides got the same fix (`-Wno-error=unused-but-set-variable` for pktgen, the same flag #570823 adds, and `-std=gnu++17` for fsuae).

### Results

**Identical apart from the self-reference (15):** alephone, bam, desmume, duckmarines, fsuae, libresprite, mrrescue, pktgen, skyemu, teeworlds, teeworlds-server, the-powder-toy, unvanquished, widelands, and wordgrinder (`lua52Packages.lua` and the `LUA_INCLUDE`/`LUA_LIB` make flags only).

**Differences that also show up between two builds of the same inputs:**

- hawkthorne-journey: file order inside the `.love` zip. The extracted contents are identical.
- swiften: the build date in `Version.h` and `swiften-config`, and the include order in `Swiften.h`. The libraries are identical.
- oxwm: the link step no longer adds an `-rpath` for `lua5_4`, so patchelf's padding in `.dynstr` is 58 bytes shorter and later sections move. NEEDED, RUNPATH, and symbol sizes are unchanged. The rest is Zig's `__anon_N` symbol numbering, which changed for 84 symbols between two identical builds.
- pdns-recursor: the binary embeds its configure arguments, and those lose `lua-5.2.4/lib/pkgconfig`. That string was the only thing keeping Lua 5.2 in the runtime closure, so the closure gets smaller. NEEDED is unchanged (it links LuaJIT). The rest is Rust symbol hash suffixes, which also differ between identical builds.

**Needs a decision rather than a diff:**

- lutris: this one is a real runtime change. The FHS environment loses `lua`, `luac`, `liblua.so.5.2`, the headers, and the `.pc` files. The input has had a `# Desmume` comment since 2019. The tracker guesses the DeSmuME runner wants `liblua5.1.so.0`, but the runner Lutris offers today (0.9.11 x86_64, not marked as default) has no `liblua` in DT_NEEDED. I didn't run it or rule out a `dlopen`, so this needs someone who uses that runner. cc @Steinhagen
- openscenegraph and radare2: the default build is identical because Lua sits behind `luaSupport ? false` and `luaBindings ? false`. With the flags turned on, openscenegraph is still byte-identical, because `OSG_USE_LOCAL_LUA_SOURCE` defaults to ON and the Lua plugin always builds its bundled 5.2.3. radare2 only differs in `libr_egg.so`, which changes on every build because `scmangle.py` runs without a seed. radare2 6.2 has no Lua bindings, and `luaBindings` goes back to the 2009 `radare` package. Removing the arguments is still an interface change, though: anyone passing `luaSupport`/`luaBindings` to `.override`, or setting `lua` or `luaBindings` in `config.radare`, would get an unexpected-argument error.
- animeko: I couldn't compare it. It's `meta.broken` and Kotlin compilation fails on both sides. From the expression, `lua5_2` can only matter to `autoPatchelfHook` for the bundled VLC libraries, and those are deleted before it runs.

### Why the inputs were there

None of the commits that added these inputs say why Lua was needed, and most date back to the package's first commit. Going through the upstream build systems instead:

**Lua was meant to come from nixpkgs, and the build stopped using it.** This is the case you described, so I think these are maintainer calls rather than plain drops:

- wordgrinder: since the 2016 init, the package passes `LUA_INCLUDE`/`LUA_LIB` for Lua 5.2, but the current Makefile ignores both and picks Lua through `LUA_PACKAGE`, which defaults to the bundled 5.1.5. Upstream says 5.1, 5.2, 5.3, and LuaJIT work, so setting `LUA_PACKAGE` to a pkg-config name would bring back nixpkgs Lua. That changes the output and would need testing. Separately, the `LUA_CPATH` wrapper pointing at `lua52Packages.luafilesystem` doesn't do anything today. Nothing in the current source requires `lfs`, `wordgrinder --exec 'print(_VERSION, pcall(require, "lfs"))'` prints `Lua 5.1 false ... dynamic libraries not enabled`, and a headless txt -> wg -> html `--convert` round trip works without the wrapper.
- openscenegraph: `luaSupport` was added in 2018 but has never used nixpkgs Lua because of `OSG_USE_LOCAL_LUA_SOURCE`, as above. Setting it to OFF makes CMake look for a system Lua 5.2 or 5.1.
- pktgen: until 2019 the package fetched a separate Lua source, which `lua5_3` replaced. Upstream's Meson option `enable_lua` now defaults to false and we don't set it, so pktgen has been shipping without Lua scripting. @stepbrobd already made that call in #570823, which drops the input.
- desmume: the input dates from the 2015 autotools build, which looked for a system Lua. The Meson build we use now has the Lua dependency commented out upstream.
- swiften: Lua came in with the 2022 "swiften: use dependencies from nix" commit, so the intent was unbundling. It only feeds Sluift, which this package doesn't install. Without system Lua, Sluift builds its bundled copy and the installed output doesn't change, so patching Sluift out isn't needed for the drop.

**Upstream builds its own Lua.** alephone, skyemu, and widelands (Eris, a Lua 5.3 fork) have no option to use a system Lua. fsuae only builds Lua with `--enable-lua`, and its configure script says not to use a system Lua. oxwm's Zig manifest pins Lua 5.4.8. bam's `make_unix.sh`, which we use, compiles the bundled copy, though upstream's `Makefile` would use `pkg-config lua` if anyone wants to unvendor it.

**The build doesn't use this Lua at all.** teeworlds got the input in 2011, in the same commit that added `bam` for its old build; the current CMake build has no Lua. libresprite scripts with Duktape/V8. duckmarines, mrrescue, and hawkthorne-journey just zip `.lua` files for LÖVE (hawkthorne's `lint` target uses a system Lua, but we don't run it). unvanquished only needs Lua for the game modules, which we don't build. the-powder-toy and pdns-recursor pick LuaJIT, which they already have.

### Proposal

- Reland the straight drops as small per-package or per-maintainer PRs, each linking its diffoscope result, so maintainers can say whether they'd rather unvendor instead.
- Ask the wordgrinder and openscenegraph maintainers whether to drop the input or switch to nixpkgs Lua. Either way, the dead wordgrinder `LUA_CPATH` wrapper can be removed. pktgen is already covered by #570823.
- For the radare2 and openscenegraph flags, either note the removal in the release notes or keep the arguments as no-ops for a release.
- Hold lutris until someone tests the DeSmuME runner, and leave animeko until it builds again.

Gaps: I only compared x86_64-linux, and several of these packages also build on Darwin and aarch64. The fsuae build failure on master probably deserves its own fix.

I'm spending way more time than I expected in nixpkgs than I expected, over the last couple of days... just wanting to help keep this on track properly.
