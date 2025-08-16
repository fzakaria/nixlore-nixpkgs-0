From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Sat, 16 Aug 2025 04:19:13 +0000
Message-ID: <433122.c3193370748@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3193370748
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a specific motivator for this change? I don’t oppose it, just trying to figure out if we gain an obvious immediate benefit from this.

This might be a misunderstanding on my part -- I think of `separateDebugInfo` as an indication the resulting binaries should support debugging. So to me, the semantics of `separateDebugInfo` is such that the binaries should be optimized like a release build but also useable with a debugger.

CMake has a notion of a release build with debug symbols and supplies flags specific to the language and compiler used. Since the default build type is a release build and derivations need to opt-in to `separateDebugInfo`, I think it makes sense to leverage CMake's support for producing a release build with debug symbols when debug info is specifically requested, for multiple languages and compilers, rather adding them as the need arises in `separate-debug-info.sh`.

Looking through CMake's GitLab (https://gitlab.kitware.com/cmake/cmake) I can see that most of the "RelWithDebugInfo" initial flags use `O2` instead of `O3` (like for GCC: https://gitlab.kitware.com/cmake/cmake/-/blob/master/Modules/Compiler/GNU.cmake#L62). I've found conflicting things online about the difference in debug-ability of binaries produced with `O2` or `O3`, and I'm not sure about the behavior of effectively changing the optimization level because `separateDebugInfo` is set (although I guess if someone explicitly wants debug information they would also want the binary to be debug-able).

Consider Meson -- we default to the `plain` build type if one isn't specified (https://github.com/NixOS/nixpkgs/blob/ad7196ae55c295f53a7d1ec39e4a06d922f3b899/pkgs/by-name/me/meson/setup-hook.sh#L26), which sets no optimization flags (https://mesonbuild.com/Release-notes-for-0-64-0.html#add-optimization-plain-option). Meson also has a notion of a release build type (`release`) and an optimized debug build type (`debugoptimized`): https://mesonbuild.com/Builtin-options.html#details-for-buildtype.

Or maybe everything I've described is based on a misunderstanding of `separateDebugInfo` or more about mapping options used to configure derivations to the functionality provided by various build systems... if it is, I apologize and I'll close this.
