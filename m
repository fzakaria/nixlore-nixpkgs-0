From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garble: 0.14.1 -> 0.14.2
Date: Sat, 13 Sep 2025 11:16:17 +0000
Message-ID: <428307.c3288111884@nixpkgs.nixlore.dev>
In-Reply-To: <428307@nixpkgs.nixlore.dev>
References: <428307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428307#issuecomment-3288111884
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428307`
Commit: [`6322e87306a1f0be81c2d872afd4d21ffc342829`](https://github.com/NixOS/nixpkgs/commit/6322e87306a1f0be81c2d872afd4d21ffc342829) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6322e87306a1f0be81c2d872afd4d21ffc342829..pull/428307/head))
Merge: [`9c7f5520459eeae56a5d102ebd92e3695fe9dc93`](https://github.com/NixOS/nixpkgs/commit/9c7f5520459eeae56a5d102ebd92e3695fe9dc93)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17695691870

---
### `x86_64-linux`

  :x: 1 package failed to build:

- garble

---

Error logs: `x86_64-linux`

garble
<pre>            [exit status 1]
            FAIL: testdata/script/seed-cache.txtar:13: unexpected command failure

    --- FAIL: TestScript/atomic (0.04s)
        testscript.go:584: # amd64 can typically run 386 programs,
            # which is handy to actually make this test useful.
            # We assume that the same applies to arm64.
            # Note that darwin is an exception compared to linux and windows,
            # as darwin/386 and darwin/arm are not supported. (0.020s)
            &gt; [amd64] [!darwin] env GOARCH=386
            &gt; [arm64] [!darwin] env GOARCH=arm
            &gt; exec garble build
            [stderr]
            Go version &quot;go1.25.0&quot; is too new; Go linker patches aren&#x27;t available for go1.25 or later yet
            [exit status 1]
            FAIL: testdata/script/atomic.txtar:9: unexpected command failure

FAIL
FAIL	mvdan.cc/garble	0.912s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- garble

---

Error logs: `aarch64-linux`

garble
<pre>            [stderr]
            Go version &quot;go1.25.0&quot; is too new; Go linker patches aren&#x27;t available for go1.25 or later yet
            [exit status 1]
            FAIL: testdata/script/basic.txtar:2: unexpected command failure

    --- FAIL: TestScript/cache (0.09s)
        testscript.go:584: # Ensure that garble knows how to handle all kinds of initial state scenarios
            # when it comes to caching. If any cache file is missing, garble should redo
            # the work and write the cache file again. See the docs below. (0.000s)
            # level1a has the regular Go build cached. (0.045s)
            # level1b has the garble build cached, but our own cache files are gone. (0.028s)
            &gt; exec garble build ./level1b
            [stderr]
            Go version &quot;go1.25.0&quot; is too new; Go linker patches aren&#x27;t available for go1.25 or later yet
            [exit status 1]
            FAIL: testdata/script/cache.txtar:14: unexpected command failure

FAIL
FAIL	mvdan.cc/garble	0.514s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- garble

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- garble
