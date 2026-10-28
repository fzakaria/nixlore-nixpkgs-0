From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: speed up the rpath search and resolve library directories as the kernel does
Date: Wed, 28 Oct 2026 14:00:13 +0000
Message-ID: <579802.c6471011088@nixpkgs.nixlore.dev>
In-Reply-To: <579802@nixpkgs.nixlore.dev>
References: <579802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579802#issuecomment-6471011088
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making these fixes. Your component-by-component walk fits my mental model of what should happen, and the tests and write-up make it easy to follow.

I fuzzed `resolveLibDir` in the following cases:
- fake store reached through a symlinked parent
- store→store links, both absolute and relative
- outside→store links
- chains
- dangling links
- loops
- `..` everywhere

For every path that exists, the result was the same directory as `realpath -e`, with no `.` or `..` left.

The only store/non-store differences came from reaching the store through its real name instead of `$NIX_STORE`, and staging doesn't recognize those either. Maybe it should.

I did find one regression, though. `resolveLibDir` assumes an absolute path, but the separate `-L <dir>` form adds its argument to `libDirs` unchanged:

https://github.com/NixOS/nixpkgs/blob/b39c2026393d561a7da43e9747991d94dfec004b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L131-L132

So a relative directory is resolved against `/` instead of `$PWD`.

| `-L` | this PR | staging (`realpath -s`) |
|---|---|---|
| `.` | `/` | `/nix/store/…-bash-interactive-5.3p20` |
| `lib` | `/lib` | `/nix/store/…-bash-interactive-5.3p20/lib` |
| `./lib` | `/lib` | `/nix/store/…-bash-interactive-5.3p20/lib` |

The `[ -d "$dir" ]` check before it, by contrast, is relative to `$PWD`. This only matters for direct `ld -L <relative>` calls with the working directory in the store. I assume this is rare, but IDK.

Something like this before the call would fix it:
```bash
[[ "$dir" == /* ]] || dir="$PWD/$dir"
```
Alternatively, skip relative directories outside the store, as the wrapper before #472652 effectively did for a bare `lib`. I don't like this option very much.

In every case we should add a test case in `cc-wrapper` for this edge.

With that fixed, this looks good to me.
