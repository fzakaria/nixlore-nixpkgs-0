From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: add tests
Date: Fri, 01 May 2026 16:43:48 +0000
Message-ID: <467609.c4360441785@nixpkgs.nixlore.dev>
In-Reply-To: <467609@nixpkgs.nixlore.dev>
References: <467609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467609#issuecomment-4360441785
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran this by cherry-picking the change in #515158, and `am`'ing this patch in a temp branch against unstable as of some arbitrary "now" (1c3fe55ad329cbcb28471bb30f05c9827f724c76).

```
 $ git cherry-pick -x ab5d8f297635412559e778e0e01b8763a664731e
 $ curl -L https://github.com/NixOS/nixpkgs/pull/467609.patch | git am
 $ nix-build --attr busybox.tests
...
/nix/store/j4j4s9lp66ws927610vb77cziw2qfgf5-busybox-1.37.0
```

So, nominally, this builds... and

```
 $ nix-store --read-log /nix/store/j4j4s9lp66ws927610vb77cziw2qfgf5-busybox-1.37.0 | grep -Ei '^(fail|pass):' | cut -d':' -f1 | sort | uniq -c
    930 PASS
```

Seems to actually have ran the test suite, and having only PASSes.
