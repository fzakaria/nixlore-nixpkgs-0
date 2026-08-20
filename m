From: "EtienneLescot" <EtienneLescot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openscreen: upstream archived, package frozen at 1.4.0 with a dead homepage
Date: Thu, 20 Aug 2026 14:02:11 +0000
Message-ID: <554708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554708
X-GitHub-Login: EtienneLescot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

`pkgs/by-name/op/openscreen/package.nix` builds `siddharthvaddem/openscreen` at `v1.4.0`. That
repository was archived by its author in June 2026 and is no longer maintained. Its README now
designates a continuation:

> OpenScreen is now archived and no longer maintained. For continued maintenance and development,
> a community-driven spin-off led by one of the core contributors is available here:
> https://github.com/EtienneLescot/openscreen

That link redirects to `getopenscreen/openscreen`, which is at 1.9.6 and actively released.

Two concrete consequences today:

1. Users installing `openscreen` get a build of an abandoned project, five minor versions behind.
2. `meta.homepage = "https://openscreen.vercel.app"` returns **HTTP 404** — it was the old
   upstream's site and is gone. `meta.description` is likewise the old upstream's self-description
   ("Free, open-source alternative to Screen Studio (sort of)").

### What needs deciding

Either re-point `src` at the continuation and bump, or mark the package unmaintained. I'd obviously
prefer the former, but I want to flag that it is **not a mechanical version bump**, so that whoever
picks it up knows what they are walking into.

### Why a straight bump is not enough

Since 1.4.0 the application grew per-platform native components:

- a ScreenCaptureKit helper on macOS,
- a PipeWire helper on Linux,
- a native compositor addon on all three platforms,
- and a build step that downloads ffmpeg.

The current derivation sets `npmRebuildFlags = [ "--ignore-scripts" ]`, so none of the native
components would be compiled, and the ffmpeg download cannot run inside the sandbox at all. A
version bump alone would therefore produce a package that builds but ships without its capture and
export paths — degraded rather than broken, which is the worse failure mode because it is silent.

Doing this properly means taking ffmpeg from nixpkgs instead of the download, and compiling the
native addons with the Nix toolchain.

The `darwin` half of `meta.platforms` also needs re-checking: the current derivation produces
`Openscreen.app` via `electron-builder`, and macOS grants screen-recording permission per bundle
identifier, so that path has to keep producing a real bundle.

One thing that does still hold: the app targets `electron ^41.2.1`, so the existing `electron_41`
pin remains correct.

### Notes

The continuation carries its own `flake.nix`, and it does build: a cold `nix build` takes about
two minutes for a 1.7G closure, and the resulting binary runs. That is now checked in its CI on
every push, so if re-pointing `src` is the direction, there is a working reference to start from
rather than a blank page.

I maintain the continuation. I am not asking anyone to adopt my packaging — I am flagging that the
package currently points at a dead project and a dead URL, and offering to help with whatever
direction you choose.

cc @Renna42 (listed maintainer)

### Metadata

Package: `openscreen`
Current version in nixpkgs: 1.4.0
Latest upstream (continuation) release: 1.9.6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554708
