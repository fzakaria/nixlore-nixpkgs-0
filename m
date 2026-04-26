From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgogdownloader: fix build
Date: Sun, 26 Apr 2026 11:54:37 +0000
Message-ID: <513613.c4321961147@nixpkgs.nixlore.dev>
In-Reply-To: <513613@nixpkgs.nixlore.dev>
References: <513613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513613#issuecomment-4321961147
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this so quickly! Looks like it's still busted on Linux, however.

Upstream issue: https://github.com/Sude-/lgogdownloader/issues/306

## `nixpkgs-review` result for [#513613](https://github.com/NixOS/nixpkgs/pull/513613)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513613`
Commit: [`9438531da28a809f091de3336eab114c26c88bfc`](https://github.com/NixOS/nixpkgs/commit/9438531da28a809f091de3336eab114c26c88bfc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9438531da28a809f091de3336eab114c26c88bfc..pull/513613/head))
Merge: [`f52e5c0311735724322b08d43aef23523fd40fb5`](https://github.com/NixOS/nixpkgs/commit/f52e5c0311735724322b08d43aef23523fd40fb5)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/24953741842

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- lgogdownloader-gui

  :x: 1 package failed to build:

- lgogdownloader

---

Error logs: `x86_64-linux`

lgogdownloader
<pre>      |                                     ^~~~~~~
      |                                     |
      |                                     const char*
/build/source/src/downloader.cpp:6884:36: note: candidate 5: &#x27;operator[](long int, const char*)&#x27; (built-in)
 6884 |         json[&quot;items&quot;] = sorted_json[&quot;items&quot;];
      |                                    ^
/build/source/src/downloader.cpp:6884:36: note: no known conversion for argument 1 from &#x27;Json::Value&#x27; to &#x27;long int&#x27;
/nix/store/v8k9iqcmz0xg2hgkcqiacq3j4fyq6w38-jsoncpp-1.9.7-dev/include/json/value.h:532:10: note: candidate 6: &#x27;Json::Value&amp; Json::Value::operator[](const Json::StaticString&amp;)&#x27;
  532 |   Value&amp; operator[](const StaticString&amp; key);
      |          ^~~~~~~~
/nix/store/v8k9iqcmz0xg2hgkcqiacq3j4fyq6w38-jsoncpp-1.9.7-dev/include/json/value.h:532:41: note: no known conversion for argument 1 from &#x27;const char [6]&#x27; to &#x27;const Json::StaticString&amp;&#x27;
  532 |   Value&amp; operator[](const StaticString&amp; key);
      |                     ~~~~~~~~~~~~~~~~~~~~^~~
make[2]: *** [CMakeFiles/lgogdownloader.dir/build.make:93: CMakeFiles/lgogdownloader.dir/src/blacklist.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/lgogdownloader.dir/build.make:79: CMakeFiles/lgogdownloader.dir/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/lgogdownloader.dir/build.make:121: CMakeFiles/lgogdownloader.dir/src/galaxyapi.cpp.o] Error 1
make[2]: *** [CMakeFiles/lgogdownloader.dir/build.make:107: CMakeFiles/lgogdownloader.dir/src/downloader.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:109: CMakeFiles/lgogdownloader.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- lgogdownloader-gui

  :x: 1 package failed to build:

- lgogdownloader

---

Error logs: `aarch64-linux`

lgogdownloader
<pre>/build/source/src/downloader.cpp:6884:37: error: invalid conversion from &#x27;const char*&#x27; to &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
 6884 |         json[&quot;items&quot;] = sorted_json[&quot;items&quot;];
      |                                     ^~~~~~~
      |                                     |
      |                                     const char*
/build/source/src/downloader.cpp:6884:36: note: candidate 5: &#x27;operator[](long int, const char*)&#x27; (built-in)
 6884 |         json[&quot;items&quot;] = sorted_json[&quot;items&quot;];
      |                                    ^
/build/source/src/downloader.cpp:6884:36: note: no known conversion for argument 1 from &#x27;Json::Value&#x27; to &#x27;long int&#x27;
/nix/store/rni6blz0fv7sz5v7027b73j8rdw6h3hn-jsoncpp-1.9.7-dev/include/json/value.h:532:10: note: candidate 6: &#x27;Json::Value&amp; Json::Value::operator[](const Json::StaticString&amp;)&#x27;
  532 |   Value&amp; operator[](const StaticString&amp; key);
      |          ^~~~~~~~
/nix/store/rni6blz0fv7sz5v7027b73j8rdw6h3hn-jsoncpp-1.9.7-dev/include/json/value.h:532:41: note: no known conversion for argument 1 from &#x27;const char [6]&#x27; to &#x27;const Json::StaticString&amp;&#x27;
  532 |   Value&amp; operator[](const StaticString&amp; key);
      |                     ~~~~~~~~~~~~~~~~~~~~^~~
make[2]: *** [CMakeFiles/lgogdownloader.dir/build.make:93: CMakeFiles/lgogdownloader.dir/src/blacklist.cpp.o] Error 1
make[2]: *** [CMakeFiles/lgogdownloader.dir/build.make:121: CMakeFiles/lgogdownloader.dir/src/galaxyapi.cpp.o] Error 1
make[2]: *** [CMakeFiles/lgogdownloader.dir/build.make:107: CMakeFiles/lgogdownloader.dir/src/downloader.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:109: CMakeFiles/lgogdownloader.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lgogdownloader

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lgogdownloader
