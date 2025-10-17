From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: fix build with cmake 4
Date: Fri, 17 Oct 2025 00:44:13 +0000
Message-ID: <452764.c3413383805@nixpkgs.nixlore.dev>
In-Reply-To: <452764@nixpkgs.nixlore.dev>
References: <452764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452764#issuecomment-3413383805
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452764`
Commit: [`2d7a3ca507fb963a8a4564ad80ad65dd04b86989`](https://github.com/NixOS/nixpkgs/commit/2d7a3ca507fb963a8a4564ad80ad65dd04b86989) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d7a3ca507fb963a8a4564ad80ad65dd04b86989..pull/452764/head))
Merge: [`a427194912b021820e92d8024e48aba47add396a`](https://github.com/NixOS/nixpkgs/commit/a427194912b021820e92d8024e48aba47add396a)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18578743193

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- openboardview
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- openboardview
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- openboardview

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

openboardview
<pre>      |                         ^
/nix/build/nix-5986-118784263/source/src/openboardview/confparse.cpp:508:12: error: &#x27;~path&#x27; is unavailable: introduced in macOS 10.15
  508 |                                                 auto nfn = filepath;
      |                                                      ^
/nix/store/b4fhdw54iry97k2cx758xmmjmawmwbhv-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__filesystem/path.h:434:25: note: &#x27;~path&#x27; has been explicitly marked unavailable here
  434 |   _LIBCPP_HIDE_FROM_ABI ~path() = default;
      |                         ^
/nix/build/nix-5986-118784263/source/src/openboardview/confparse.cpp:509:11: error: &#x27;operator+=&#x27; is unavailable: introduced in macOS 10.15
  509 |                                                 nfn += &quot;~&quot;;
      |                                                     ^
/nix/store/b4fhdw54iry97k2cx758xmmjmawmwbhv-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__filesystem/path.h:575:31: note: &#x27;operator+=&#x27; has been explicitly marked unavailable here
  575 |   _LIBCPP_HIDE_FROM_ABI path&amp; operator+=(const value_type* __x) {
      |                               ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [src/openboardview/CMakeFiles/openboardview.dir/build.make:102: src/openboardview/CMakeFiles/openboardview.dir/confparse.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
3 warnings generated.
make[1]: *** [CMakeFiles/Makefile2:364: src/openboardview/CMakeFiles/openboardview.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- openboardview

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

openboardview
<pre>      |                         ^
/nix/build/nix-6087-2745161286/source/src/openboardview/confparse.cpp:508:12: error: &#x27;~path&#x27; is unavailable: introduced in macOS 10.15
  508 |                                                 auto nfn = filepath;
      |                                                      ^
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__filesystem/path.h:434:25: note: &#x27;~path&#x27; has been explicitly marked unavailable here
  434 |   _LIBCPP_HIDE_FROM_ABI ~path() = default;
      |                         ^
/nix/build/nix-6087-2745161286/source/src/openboardview/confparse.cpp:509:11: error: &#x27;operator+=&#x27; is unavailable: introduced in macOS 10.15
  509 |                                                 nfn += &quot;~&quot;;
      |                                                     ^
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__filesystem/path.h:575:31: note: &#x27;operator+=&#x27; has been explicitly marked unavailable here
  575 |   _LIBCPP_HIDE_FROM_ABI path&amp; operator+=(const value_type* __x) {
      |                               ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [src/openboardview/CMakeFiles/openboardview.dir/build.make:102: src/openboardview/CMakeFiles/openboardview.dir/confparse.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
3 warnings generated.
make[1]: *** [CMakeFiles/Makefile2:364: src/openboardview/CMakeFiles/openboardview.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
