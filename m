From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sat, 18 Oct 2025 20:39:44 +0000
Message-ID: <452435.c3418801042@nixpkgs.nixlore.dev>
In-Reply-To: <452435@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#issuecomment-3418801042
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452435`
Commit: [`74f5641755f28fb1fa05a5b737b46bbba3a1fb0b`](https://github.com/NixOS/nixpkgs/commit/74f5641755f28fb1fa05a5b737b46bbba3a1fb0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74f5641755f28fb1fa05a5b737b46bbba3a1fb0b..pull/452435/head))
Merge: [`abfa72077ea5b64fb6d02a7228c5fe0e95fa6351`](https://github.com/NixOS/nixpkgs/commit/abfa72077ea5b64fb6d02a7228c5fe0e95fa6351)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18620245912

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- clementine
- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- clementine
- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

libsForQt5.liblastfm
<pre>   97 | lastfm::Fingerprint::generate( FingerprintableSource* ms ) throw( Error )
      |                                                            ^~~~~~~~~~~~~~
/nix/build/nix-98316-4199680448/source/src/fingerprint/Fingerprint.cpp:97:60: note: use &#x27;noexcept(false)&#x27; instead
   97 | lastfm::Fingerprint::generate( FingerprintableSource* ms ) throw( Error )
      |                                                            ^~~~~~~~~~~~~~
      |                                                            noexcept(false)
/nix/build/nix-98316-4199680448/source/src/fingerprint/Fingerprint.cpp:309:91: error: ISO C++17 does not allow dynamic exception specifications [-Wdynamic-exception-spec]
  309 | lastfm::Fingerprint::decode( QNetworkReply* reply, bool* complete_fingerprint_requested ) throw( Error )
      |                                                                                           ^~~~~~~~~~~~~~
/nix/build/nix-98316-4199680448/source/src/fingerprint/Fingerprint.cpp:309:91: note: use &#x27;noexcept(false)&#x27; instead
  309 | lastfm::Fingerprint::decode( QNetworkReply* reply, bool* complete_fingerprint_requested ) throw( Error )
      |                                                                                           ^~~~~~~~~~~~~~
      |                                                                                           noexcept(false)
4 errors generated.
make[2]: *** [src/fingerprint/CMakeFiles/lastfm_fingerprint5.dir/build.make:113: src/fingerprint/CMakeFiles/lastfm_fingerprint5.dir/Fingerprint.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:262: src/fingerprint/CMakeFiles/lastfm_fingerprint5.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 86%] Built target TrackTest
[ 88%] Built target UrlBuilderTest
make: *** [Makefile:146: all] Error 2</pre>

libsForQt5.qjson
<pre>json_scanner.cc:4077:39: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4077 |     void yyFlexLexer::yyunput( int c, register char* yy_bp)
      |                                       ^~~~~~~~
json_scanner.cc:4079:2: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4079 |         register char *yy_cp;
      |         ^~~~~~~~
json_scanner.cc:4089:3: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4089 |                 register yy_size_t number_to_move = (yy_n_chars) + 2;
      |                 ^~~~~~~~
json_scanner.cc:4090:3: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4090 |                 register char *dest = &amp;YY_CURRENT_BUFFER_LVALUE-&gt;yy_ch_buf[
      |                 ^~~~~~~~
json_scanner.cc:4092:3: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4092 |                 register char *source =
      |                 ^~~~~~~~
17 errors generated.
make[2]: *** [src/CMakeFiles/qjson-qt5.dir/build.make:127: src/CMakeFiles/qjson-qt5.dir/json_scanner.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:142: src/CMakeFiles/qjson-qt5.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

libsForQt5.liblastfm
<pre>   52 |       public std::iterator&lt;std::random_access_iterator_tag, T&gt;
      |                   ^
/nix/build/nix-7223-2860166821/source/src/fingerprint/fplib/FloatingAverage.h:102:40: note: in instantiation of member class &#x27;CircularArray&lt;double&gt;::iterator&#x27; requested here
  102 |    typename CircularArray&lt;T&gt;::iterator m_valIt;
      |                                        ^
/nix/build/nix-7223-2860166821/source/src/fingerprint/fplib/FingerprintExtractor.cpp:106:28: note: in instantiation of template class &#x27;FloatingAverage&lt;double&gt;&#x27; requested here
  106 |    FloatingAverage&lt;double&gt; m_normWindow;
      |                            ^
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__iterator/iterator.h:23:29: note: &#x27;iterator&lt;std::random_access_iterator_tag, double&gt;&#x27; has been explicitly marked deprecated here
   23 | struct _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 iterator {
      |                             ^
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:731:41: note: expanded from macro &#x27;_LIBCPP_DEPRECATED_IN_CXX17&#x27;
  731 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:696:49: note: expanded from macro &#x27;_LIBCPP_DEPRECATED&#x27;
  696 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:262: src/fingerprint/CMakeFiles/lastfm_fingerprint5.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

libsForQt5.qjson
<pre>json_scanner.cc:4077:39: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4077 |     void yyFlexLexer::yyunput( int c, register char* yy_bp)
      |                                       ^~~~~~~~
json_scanner.cc:4079:2: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4079 |         register char *yy_cp;
      |         ^~~~~~~~
json_scanner.cc:4089:3: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4089 |                 register yy_size_t number_to_move = (yy_n_chars) + 2;
      |                 ^~~~~~~~
json_scanner.cc:4090:3: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4090 |                 register char *dest = &amp;YY_CURRENT_BUFFER_LVALUE-&gt;yy_ch_buf[
      |                 ^~~~~~~~
json_scanner.cc:4092:3: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 4092 |                 register char *source =
      |                 ^~~~~~~~
17 errors generated.
make[2]: *** [src/CMakeFiles/qjson-qt5.dir/build.make:127: src/CMakeFiles/qjson-qt5.dir/json_scanner.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:142: src/CMakeFiles/qjson-qt5.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
