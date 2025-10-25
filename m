From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanodbc: fix build with cmake4, mark as broken on darwin
Date: Sat, 25 Oct 2025 18:54:14 +0000
Message-ID: <455607.c3447246114@nixpkgs.nixlore.dev>
In-Reply-To: <455607@nixpkgs.nixlore.dev>
References: <455607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455607#issuecomment-3447246114
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455607`
Commit: [`3b2174d91d6d586eb009fef11681013a0afbb60d`](https://github.com/NixOS/nixpkgs/commit/3b2174d91d6d586eb009fef11681013a0afbb60d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b2174d91d6d586eb009fef11681013a0afbb60d..pull/455607/head))
Merge: [`f561332bb561945b0488030209a596c82324aac4`](https://github.com/NixOS/nixpkgs/commit/f561332bb561945b0488030209a596c82324aac4)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18807059308

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- irods
- irods-icommands

  :white_check_mark: 1 package built:

- nanodbc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- irods
- irods-icommands

  :white_check_mark: 1 package built:

- nanodbc

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nanodbc

---

Error logs: `x86_64-darwin`

nanodbc
<pre>      |                                                 ^
/nix/store/1h3bqrd2kvj4afq9xkaxvx4skdnfbql2-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__string/char_traits.h:83:8: note: &#x27;char_traits&lt;unsigned char&gt;&#x27; has been explicitly marked deprecated here
   83 | struct _LIBCPP_DEPRECATED_(
      |        ^
/nix/store/1h3bqrd2kvj4afq9xkaxvx4skdnfbql2-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:697:53: note: expanded from macro &#x27;_LIBCPP_DEPRECATED_&#x27;
  697 | #      define _LIBCPP_DEPRECATED_(m) __attribute__((__deprecated__(m)))
      |                                                     ^
/nix/build/nix-12813-1250989245/source/nanodbc/nanodbc.cpp:3619:54: error: &#x27;char_traits&lt;unsigned char&gt;&#x27; is deprecated: char_traits&lt;T&gt; for T not equal to char, wchar_t, char8_t, char16_t or char32_t is non-standard and is provided for a temporary period. It will be removed in LLVM 19, so please migrate off of it. [-Werror,-Wdeprecated-declarations]
 3619 |             drv.name = string(&amp;descr[0], &amp;descr[std::char_traits&lt;NANODBC_SQLCHAR&gt;::length(descr)]);
      |                                                      ^
/nix/store/1h3bqrd2kvj4afq9xkaxvx4skdnfbql2-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__string/char_traits.h:83:8: note: &#x27;char_traits&lt;unsigned char&gt;&#x27; has been explicitly marked deprecated here
   83 | struct _LIBCPP_DEPRECATED_(
      |        ^
/nix/store/1h3bqrd2kvj4afq9xkaxvx4skdnfbql2-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:697:53: note: expanded from macro &#x27;_LIBCPP_DEPRECATED_&#x27;
  697 | #      define _LIBCPP_DEPRECATED_(m) __attribute__((__deprecated__(m)))
      |                                                     ^
4 errors generated.
make[2]: *** [CMakeFiles/nanodbc.dir/build.make:79: CMakeFiles/nanodbc.dir/nanodbc/nanodbc.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:174: CMakeFiles/nanodbc.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nanodbc

---

Error logs: `aarch64-darwin`

nanodbc
<pre>      |                                                 ^
/nix/store/245wgmjlkq2swfkb138xh1jvb41ag8mh-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__string/char_traits.h:83:8: note: &#x27;char_traits&lt;unsigned char&gt;&#x27; has been explicitly marked deprecated here
   83 | struct _LIBCPP_DEPRECATED_(
      |        ^
/nix/store/245wgmjlkq2swfkb138xh1jvb41ag8mh-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:697:53: note: expanded from macro &#x27;_LIBCPP_DEPRECATED_&#x27;
  697 | #      define _LIBCPP_DEPRECATED_(m) __attribute__((__deprecated__(m)))
      |                                                     ^
/nix/build/nix-6071-649222069/source/nanodbc/nanodbc.cpp:3619:54: error: &#x27;char_traits&lt;unsigned char&gt;&#x27; is deprecated: char_traits&lt;T&gt; for T not equal to char, wchar_t, char8_t, char16_t or char32_t is non-standard and is provided for a temporary period. It will be removed in LLVM 19, so please migrate off of it. [-Werror,-Wdeprecated-declarations]
 3619 |             drv.name = string(&amp;descr[0], &amp;descr[std::char_traits&lt;NANODBC_SQLCHAR&gt;::length(descr)]);
      |                                                      ^
/nix/store/245wgmjlkq2swfkb138xh1jvb41ag8mh-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__string/char_traits.h:83:8: note: &#x27;char_traits&lt;unsigned char&gt;&#x27; has been explicitly marked deprecated here
   83 | struct _LIBCPP_DEPRECATED_(
      |        ^
/nix/store/245wgmjlkq2swfkb138xh1jvb41ag8mh-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:697:53: note: expanded from macro &#x27;_LIBCPP_DEPRECATED_&#x27;
  697 | #      define _LIBCPP_DEPRECATED_(m) __attribute__((__deprecated__(m)))
      |                                                     ^
4 errors generated.
make[2]: *** [CMakeFiles/nanodbc.dir/build.make:79: CMakeFiles/nanodbc.dir/nanodbc/nanodbc.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:174: CMakeFiles/nanodbc.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
