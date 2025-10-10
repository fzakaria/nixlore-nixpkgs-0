From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 16:28:38 +0000
Message-ID: <450570.c3391066124@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3391066124
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3390973505, we *do* already effectively package CMake 3 – some 27 minor versions of it, in fact, starting at 3.5, because CMake has native backwards‐compatibility functionality to emulate old versions. We can “pin” a version like CMake 3.10 for packages that haven’t updated upstream by setting the policy version – this is just a matter of adding `cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10") ];`, rather than changing `cmake` to `cmake_3_10`. So reintroducing `cmake3` won’t make handling the fallout meaningfully easier, as it’s just swapping one method of pinning for another, and old versions introduce their own maintenance burden – as I explained in my other comment, what we’re seeing here is a *consequence* of many upstreams pinning an old version for compatibility, even after it started to come with warnings about its upcoming removal.

It’s true that we prefer upstreamable solutions, and to not to add flags that will become obsolete, where we can avoid it – but a `substituteInPlace` to patch the policy version is only a few additional lines, and the flag is perfectly acceptable if there are a bunch of nested CMake files that would need elaborate patching. Thankfully, as we are already behind other distributions on the upgrade to CMake 4, most active upstreams already have fixes available – whether in new released versions we can bump to, merged commits we can fetch, or patches in upstream PRs or from other distributions that we can pick.

Our written guidelines [specifically advise against packaging multiple versions](https://github.com/NixOS/nixpkgs/blob/ed7225c76c3d70ef1f3a0964a73278703685c75c/pkgs/README.md#versioning) unless necessary:

> Because every version of a package in Nixpkgs creates a potential maintenance burden, old versions of a package should not be kept unless there is a good reason to do so. For instance, Nixpkgs contains several versions of GCC because other packages don’t build with the latest version of GCC. Other examples are having both the latest stable and latest pre-release version of a package, or to keep several major releases of an application that differ significantly in functionality.

How many packages need to regress to justify packaging multiple versions is of course a judgement call. The versions for which CMake 4 has removed emulation support are all a decade or more old; we have removed LLVM and GCC versions that are much younger than that. In this case, the initial batch of fixes only uncovered one or two packages that needed any changes beyond the equivalent of a version pin, and although I haven’t reviewed all of the many subsequent fix PRs, I would expect that very few of those packages require anything more than that. Since we can still pin the behaviour of CMake 3.5 from 2016, as far as I’m aware, there have been less than a handful of *true* regressions here – regressions that cannot be fixed simply by opting in to a newer compatibility version with the same work as a version pin, instead requiring actual patches of the CMake files to not rely on behaviour that was deprecated and changed a decade ago. That’s well below the bar we package multiple versions for, so I don’t think it makes sense to go against standard practice to do so here.

(I recognize that there have been many regressions from packages requesting compatibility with ancient CMake versions even though they don’t need it – but those wouldn’t be fixed by merging this PR. There would still need to be changes to those packages relating to the CMake version. I’m just saying that since our CMake 4 already supports all the way down to CMake 3.5 and very little seems to actually require behaviour older than that, this PR does not make almost any of those changes easier, in comparison to the costs.)
