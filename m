From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: removing deprecated gold linker from binutils
Date: Fri, 10 Oct 2025 22:17:53 +0000
Message-ID: <450815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450815
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a top-level issue to track ongoing work to remove the `gold` linker bundled with `binutils` due to upstream deprecation. The following list is high-level progress; skip ahead for discussion or refer to the [Discourse thread](https://discourse.nixos.org/t/removing-gold-from-nixpkgs/70496) for additional context.

- [ ] Migrate `gold`-dependent packages
  - [ ] GHC/Haskell
        Note that this is probably the most impacted by `gold` removal; it's sort of everywhere in the Haskell building libraries. I don't have any horse in the race as far as `ld.bfd` or `lld` goes, but it'd be ideal to not end up with slower link times than with `gold`.
    - [ ] @trofi is looking into performance regressions by just using `ld.bfd` as a fallback (maybe we can just use it?)
    - [ ] @TeofilC has [existing work](https://github.com/NixOS/nixpkgs/pull/416089) to use `lld` which may come into play. We should reuse that work to the extent it's useful (thanks @TeofilC!)
  - [x] Swift
    - [x] @reckenrode suggests waiting for linker changes here until an in-progress migration for the Swift infrastructure is complete. The tighter coupling with clang  means that the situation may look very different by the time that migration is done, we'll defer to @reckenrode
  - [x] `pagmo2` (/cc @costrouc)
  - [x] `foundationdb` (/cc @lostnet @thoughtpolice)
  - [x] veloren
- [ ] Not necessarily dependent but warrants eyes after a ripgrep
  - [ ] Patches for mongo, `rocm-modules/6/llvm`
- [ ] Remove `gold`
  - [ ] Probably deserves a release notes entry since this feels like a breaking change

---

## Summary

The maintainers of `binutils` are sunsetting the `gold` linker as the maintainers for that project are no long actively contributing to it ([mailing list note](https://lists.gnu.org/archive/html/info-gnu/2025-02/msg00001.html)). While there's no abject breakage or outstanding vulnerabilities against `gold`, the removal of bundled `gold` in `binutils` means that we're (at time of writing) prevented from moving onto `binutils` 2.45. I recently [backported patches to `binutils` 2.44 with fixes](https://github.com/NixOS/nixpkgs/pull/449376) but that's obviously not very sustainable for long.

It's late in the release cycle to do this for 25.11 but we should get moving on this so that we can remove `gold` in a timely manner without breaking things and any packages going haywire, so this issue will serve to track progress.

NB: I (@tylerjl) have no special experience with `binutils` or `gold`, I just consider this some toil I'm capable of orchestrating while more-capable maintainers do more important things 🙂 I have no attachment to this effort so I'm not at all opposed to delegating any or all of this to someone who has more experience with the toolchain.

## Plan

The [Discourse thread](https://discourse.nixos.org/t/removing-gold-from-nixpkgs/70496) contains most of the discussion for context, but broadly:

- We can't stay on `gold`, so we need to remove it after migrating impacted packages.
- The default `ld.bfd` linker is the fallback but _may_ impact performance for impacted packages.
- We'll need to migrate packages to either a fallback like `ld.bfd` and validate the slowdown impact isn't problematic or do some legwork to move those packages onto potentially-better-performing linkers like `lld` or `mold`.

Thus the plan is:
- Migrate impacted packages
- Remove `gold` once nothing else depends on it

### Performance

As a small note here, whether I attempt to change linkers or someone else does, we'll need to benchmark (at least to some degree) to ensure we don't bloat link-times. A simple CLI benchmark against both strategies is probably fine; as long as we have some sort of idea of the impact. `lld` is more widely-used these days and might be suitable; `mold` is also supposed to be pretty performant.

## Coordinating

A few folks have volunteered for various packages which I'm grateful for and will consider those delegated unless I hear otherwise. Please just say so here if you want to claim work on a package and I'll track it, otherwise I'll make progress as I'm able to.

I'll try and nudge this along as I'm able as a low-key organized effort.

---

#### Status as of `Tue, 1 Sep 2026 16:40:01 +0000`

- @trofi [has reported `ld.bfd` link-times to upstream and seeing nice results back](https://sourceware.org/PR33530)
- @TeofilC [has reopened their PR for GHC `lld` support](https://github.com/NixOS/nixpkgs/pull/416089). Addressing feedback from @sternenseemann is next.
- One time-sensitive question I'm not sure about is whether it's worth trying to add a warning assertion anywhere to make the deprecation less bumpy, but `binutils` is at the root of the dependency tree for so many packages and already enables `gold` by default so I'd think it'd just create a lot of noise for everbody be default and we should probably just remove it with a release note when it does eventually happen.
- This [swift 6.x PR](https://github.com/NixOS/nixpkgs/pull/557896) will obviate swift's dependency on `gold`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450815
