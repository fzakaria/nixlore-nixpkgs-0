From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghostty{,-bin}: 1.3.1 -> 1.4.0
Date: Tue, 27 Oct 2026 19:27:34 +0000
Message-ID: <579717.c6451520553@nixpkgs.nixlore.dev>
In-Reply-To: <579717@nixpkgs.nixlore.dev>
References: <579717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6451520553
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the same bump locally before seeing this PR. I found one thing worth handling in this PR: 1.4.0 now installs a static `libghostty-vt.a` (plus `share/pkgconfig/libghostty-vt-static.pc`) alongside the shared library. 1.3.1 only shipped `libghostty-vt.so` and `libghostty-vt.pc`.

The static archive keeps references to the Zig compiler, the dependency cache, and `glibc-dev`, so they all end up in the runtime closure:

```
$ nix-store -q --references result | grep -E 'zig|cache|dev'
/nix/store/…-glibc-2.44-57-dev
/nix/store/…-ghostty-cache-1.4.0
/nix/store/…-zig-0.17.0
```

| | closure size |
| --- | --- |
| with `libghostty-vt.a` | 1.8 GiB |
| without | 935 MiB |

Upstream's `build.zig` installs the static library unconditionally for non-dependency builds, so there's no flag to turn it off. Since `libghostty-vt` is packaged separately for anyone who wants to link against it, I dropped it.

```nix
  # The static libghostty-vt references the Zig compiler and dependency cache,
  # bloating the closure. Use the libghostty-vt package to link against it.
  postInstall = ''
    rm $out/lib/libghostty-vt.a $out/share/pkgconfig/libghostty-vt-static.pc
  '';
```

I also considered making a `static` output, but I think the `libghostty-vt` packaging is clearer.

With the change above, `$out` no longer references zig, the cache, or glibc-dev, and everything still works.

------

Separately: `nixosTests.terminal-emulators.ghostty` currently times out on both 1.3.1 and 1.4.0. Ghostty only reads `$SHELL` when it thinks it was launched from a CLI, so it ignores the test's `SHELL=$command` and starts the login shell. Using `ghostty -e $command` fixes it.
