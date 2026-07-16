From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glew: restore EGL+GLX compatibility patch
Date: Thu, 16 Jul 2026 10:46:04 +0000
Message-ID: <542400.c4990948650@nixpkgs.nixlore.dev>
In-Reply-To: <542400@nixpkgs.nixlore.dev>
References: <542400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542400#issuecomment-4990948650
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>... isn't needed anymore

I don't think this refers to any upstream GLEW change (nothing in the sourceforge changelog is relevant, as you noted). It's a purely downstream/Arch-side decision, and reading the two commits back to back makes it fairly clear what happened:

**Commit 1 (2.3.0-1, Jan 4)**: drops `egl+glx.patch`, but `build()`/`package()` are otherwise [unchanged](https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/commit/dfa7ffb3a91b17ff8498aeed0280077729961283?file_path=PKGBUILD#line_c13dbcca9_40). Arch is still forcing `SYSTEM=linux-egl` for the actual shipped `libGLEW.so`, and still hand-building a separate `glxewinfo` binary. So after this commit, the shipped library is EGL-only, with no GLX dispatch fallback, because the patch that provided that fallback is gone.

**Commit 2 (2.3.0-2, Jan 5)**, "fully disable egl hack - it breaks now symbol exporting and isn't needed anymore": this is where `SYSTEM=linux-egl` actually gets [removed](https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/commit/259c7a60565814d07ce2ccce92a0edc4a8728e5a?file_path=PKGBUILD#line_9b9baac1e_37), replaced by a plain `make STRIP=` (upstream's autodetected default, i.e. GLX) and `make install.all` (a single-flavor install).

I read this way: "the egl hack" isn't the patch file, it's the whole scheme of force-building the shipped lib as EGL-only and papering over GLX consumers with a runtime patch. "It breaks now" describes the expected fallout of commit 1 (patch gone, EGL-only build left standing), not some new incompatibility between the patch and 2.3.0 source. And "isn't needed anymore" means: once they stop force-building EGL and just ship the plain default flavor, there's nothing left for the patch to reconcile.

This is my own reading of the diffs, there's no linked issue or discussion from Andreas explaining it further, so treat it as an inference rather than a confirmed statement. I rebuilt the patch against 2.3.1 and confirmed it builds cleanly and dependents start up fine, which is consistent with the patch itself never having been the problem.

For nixpkgs specifically: our default (`enableEGL = true`) mirrors Arch's old "force EGL build" approach. Dropping the patch while keeping that default reproduces exactly the interim broken state from Arch's day-1 commit, not Arch's actual end state. There are two internally consistent options: keep `enableEGL` defaulting to true *and* keep the patch (what I've restored), or drop the patch and default to non-EGL like Arch's final config actually does.
