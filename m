From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: 0-unstable-2026-07-18 -> 0-unstable-2026-10-02
Date: Thu, 01 Oct 2026 23:33:23 +0000
Message-ID: <569225.c5942703349@nixpkgs.nixlore.dev>
In-Reply-To: <569225@nixpkgs.nixlore.dev>
References: <569225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569225#issuecomment-5942703349
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569225`
Commit: `62c1fe0cee63e78ba7ab47590f6b1e3fedcde70b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pegasus-frontend

---

pegasus-frontend
<pre>              |                  ~~~~~~~~~^~~~~~~~~~
/build/source/src/backend/parsers/MetaFile.cpp:140:16: error: no match for call to &#x27;(const std::function&lt;void(const metafile::Error&amp;)&gt;) (&lt;brace-enclosed initializer list&gt;)&#x27;
  140 |         onError({ linenum, LOGMSG(&quot;line invalid, skipped&quot;) });
      |         ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  • there is 1 candidate
    /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/std_function.h:324:11:
      324 |     class function&lt;_Res(_ArgTypes...)&gt;
          |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
    • candidate 1: &#x27;_Res std::function&lt;_Res(_ArgTypes ...)&gt;::operator()(_ArgTypes ...) const [with _Res = void; _ArgTypes = {const metafile::Error&amp;}]&#x27;
      /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/std_function.h:577:7:
        577 |       operator()(_ArgTypes... __args) const
            |       ^~~~~~~~
      • no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const metafile::Error&amp;&#x27;
        /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/std_function.h:577:27:
          577 |       operator()(_ArgTypes... __args) const
              |                  ~~~~~~~~~^~~~~~~~~~
make[2]: *** [src/backend/CMakeFiles/pegasus-backend.dir/build.make:226: src/backend/CMakeFiles/pegasus-backend.dir/parsers/MetaFile.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1549: src/backend/CMakeFiles/pegasus-backend.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
