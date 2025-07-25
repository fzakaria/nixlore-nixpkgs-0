From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 25 Jul 2025 21:49:06 +0000
Message-ID: <426401.c3120468029@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3120468029
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that CMake searches not only via `pkg-config`, but also via standard search paths, and that nixpkgs injects some stuff into `gcc`'s path that makes it find `snappy` includes of the `1.2.2` version as well.

Some hints: https://stackoverflow.com/questions/72409928/cmake-find-packagex-version-always-selects-highest-version-of-x-if-multiple

> When breaking ties in that search procedure, it goes in **file system order**. This depends on your file system, so it's unspecified.

This suggests CMake build are actually always nondeterministic (depending on the build machine) in the presence of multiple versions.

Looks like nixpkgs should really set [`CMAKE_FIND_PACKAGE_SORT_ORDER`](https://cmake.org/cmake/help/v4.1/variable/CMAKE_FIND_PACKAGE_SORT_ORDER.html#variable:CMAKE_FIND_PACKAGE_SORT_ORDER). I'll file an issue for that:

* #428457

---

Frustratingly, no combination of values for `-DCMAKE_FIND_PACKAGE_SORT_ORDER` and `-DCMAKE_FIND_PACKAGE_SORT_DIRECTION` seems to be able to pick up the snappy `1.2.1` that I prefix to my `PKG_CONFIG_PATH`...
