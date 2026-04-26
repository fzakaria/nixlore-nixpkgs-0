From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sun, 26 Apr 2026 16:30:59 +0000
Message-ID: <511070.r4177157784@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#pullrequestreview-4177157784
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I definitely don’t feel great about this, if we can avoid it. I don’t want to hard‐block it, if it’s really going to be an immense headache, but here are my thoughts:

We generally try to provide a compilation environment close to the standard Xcode one. Sure, we remove some cruft and redundant stuff from the SDK, we have a slightly different LLVM, some stuff we build from source using newer source releases, etc. – but fundamentally we try to give a build environment that is broadly structured like a standard macOS build environment with the macOS APIs and behaviour. We rely on the fact that lots of people use macOS and so upstream software tends to build successfully for macOS when given a build environment enough like a standard one. Hence the move to packaging the SDK as a whole and making `xcrun` work, dropping the `pkg-config` files from `libGL`, and so on. When we do diverge from the macOS standard, e.g. libc++ in the past, it often ends up causing us pain and causing interoperability problems.

GNU libiconv clearly isn’t quite compatible with the macOS one – we have to patch it up a fair bit here to get it to mimic the system one, which I already don’t love (we could presumably drop that ABI‐compatibility flag entirely as unused otherwise, and keep `libiconvReal` a stock GNU libiconv). Since iconv is a standard interface, it’s reasonable to say that the result is hopefully *functionally* compatible… but it’s definitely not bug‐compatible: it behaves differently in the face of that specific check.

That means that you can develop a program for macOS using Nix, have everything be fine, and then end up surprised that it behaves differently when built and run with a standard macOS build environment. It doesn’t seem *impossible* that there might be some macOS‐centric software that specifically expects Apple’s behaviour, either, even if it’s non‐compliant. (After all, there’s apparently enough stuff expecting the `UTF-8-MAC` encoding that we need to patch that in?)

There’s of course some other ways this kind of thing can already happen, but we mostly remove things rather than add them, and when we do change things it’s usually more along the lines of “using a newer version of a library Apple bundles in the SDK” or “patching them newer source releases to support older macOS versions” than “using an entirely different codebase to implement a standard system interface”.

So I’m wondering just how prevalent this issue is, and if it’s really worth taking this step to work around it?

(FWIW, I don’t think the Autoconf version itself matters here? I believe it’s the `AM_ICONV` macro shipped with GNU gettext. I couldn’t find any change relating to iconv in Autoconf 2.73.)

There’s only six files in Nixpkgs  `master` that have `am_cv_func_iconv_works` in them, and one of them is actually `pkgs/stdenv/linux/default.nix`. Admittedly, that’s probably not all of the workarounds – there’s also `pkgs/tools/security/pinentry/gettext-0.25.patch`, which patches `configure.ac` to pull in gettext explicitly as a dependency, which we set `am_cv_func_iconv_works` in the build environment for, which I guess means that it propagates down when you pull in gettext, which… sure. Even with a pretty generous search query, it doesn’t seem like there’s that many of these workarounds. Some of them, like 5cbaaede1463a347912915980a9f2947e499db7c and d7ebb03b7b4b3908e48ed83b8276d6532c172491, were actually added for Linux.

I realize that this could get worse over time, and that not every build failure will necessarily have a workaround in tree already. But since Homebrew and MacPorts don’t and most likely won’t ever use GNU libiconv by default, if this ends up being a widespread problem, they’ll be incentivized to find maintainable solutions. I realize they don’t necessarily habitually regenerate `./configure` scripts, but they’ll have to sometimes, and upstream projects will gradually migrate to the newer versions too.

It seems like this is one of those things where we have a bunch of vendored copies of something that impede our ability to do a fix in one central place. Things that pull in GNU gettext explicitly to get `AM_ICONV` already work out of the box with `autoreconfHook`; if we had to do something somewhere other than leaf packages to mitigate this issue, perhaps we could just teach `autoreconfHook` to more reliably use our packaged gettext for `AM_ICONV`. (Since Homebrew [pass the same environment variable](https://github.com/Homebrew/homebrew-core/blob/86874a5550ba4d9c68668f609119e587c25267c4/Formula/g/gettext.rb#L36-L38) in their gettext build, and have only two other occurrences of `am_cv_func_iconv_works` in tree, maybe they’re just doing better than us at making sure the packaged gettext is present when regenerating stuff.)

Ultimately, I’m inclined to wait and see if this actually becomes a substantial problem, likely favour adding an explicit dependency on GNU gettext rather than overriding the cache variable directly where possible, and try to match how Homebrew and MacPorts approach the problem if it becomes more significant – ideally, we can get fixes as far upstream as possible and match our peers, since we’re going to be far from the only people running into this if it gets bad. For now, I fear the cure here is worse than the disease.

But if you strongly disagree and really want this to land in 26.05 and we can’t hash it out before the freeze, it’s okay to not treat this as a strict veto on merging :)
