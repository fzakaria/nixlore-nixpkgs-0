From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: build binary only
Date: Fri, 11 Sep 2026 12:54:54 +0000
Message-ID: <562109.r5178845826@nixpkgs.nixlore.dev>
In-Reply-To: <562109@nixpkgs.nixlore.dev>
References: <562109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562109#pullrequestreview-5178845826
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not a filed issue, no, and it isn't caused by this diff (`postInstall` runs after `checkPhase`). But I think it points at a better fix for both problems, so I'm requesting changes.

The Darwin failure is in `checkPhase`: 15 of the 52 tests in the `librio` test binary panic with

```
thread 'tests::drives_a_real_shell_and_reads_cells' panicked at librio/src/lib.rs:1847:52:
spawn shell: Custom { kind: PermissionDenied, error: "Failed to spawn command '/usr/bin/login': Operation not permitted (os error 1)" }
```

Those tests spawn a real PTY through `/usr/bin/login`, which is setuid root on macOS and denied on the review runner. The same tests exist in v0.5.25, which Hydra built fine on aarch64-darwin, so this looks specific to the runner's sandbox. Hydra hasn't built 0.5.27 on aarch64-darwin yet, so there's no confirmation for the current version either way.

Both the static archives and the failing tests come from workspace members that the `rio` binary doesn't need: `librio` and `libsugarloaf` are `crate-type = ["rlib", "staticlib"]` embedding libraries, and the default workspace-wide `cargo build`/`cargo test` builds and tests them anyway. Instead of deleting the archives after the fact, could you restrict the build and tests to the binary crate?

```nix
cargoBuildFlags = [ "-p" "rioterm" ];
cargoTestFlags = [ "-p" "rioterm" ];
```

We haven't tested this, but it should:

- stop producing the ~1.4 GB of `.a` files at all, so the `rm` isn't needed and the build is shorter;
- stop running the `librio` shell-spawning tests, which would most probably fix the aarch64-darwin failure too.

Things worth checking when you try it: that `--no-default-features --features x11,wayland` still resolves when scoped to `rioterm`, that the existing `checkFlags` skips still apply, and whether `$out/lib` ends up empty (the leftover `.so`/`.dylib` files from `rio-backend`, `sugarloaf` and `librio-wasm` aren't used by the binary either).

For reference, this affects Darwin as well: the aarch64-darwin 0.5.25 output is 302 MB narsize, of which `liblibrio.a` alone is 272 MB, and 0.5.27 adds `libsugarloaf` on top.

Assisted-by: Claude Code (claude-opus-5)
