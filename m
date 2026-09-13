From: "achimcc" <achimcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tetragon: closure retains the full Go toolchain (~257 MiB) as a runtime dependency
Date: Sun, 13 Sep 2026 10:54:58 +0000
Message-ID: <562854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562854
X-GitHub-Login: achimcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

(also present on 26.05 with tetragon 1.6.0)

### Describe the bug

`tetragon` keeps a runtime reference to `go`, so the whole Go toolchain ends up in its closure. Go is not needed at runtime (the BPF objects are shipped prebuilt).

- nixos-unstable, tetragon 1.7.1: closure 506.5 MiB, of which `go-1.26.7` is 257.3 MiB
- nixos-26.05, tetragon 1.6.0: closure 497.9 MiB, of which `go-1.26.6` is 257.3 MiB

### Steps to reproduce

```
out=$(nix eval --raw github:NixOS/nixpkgs/nixos-unstable#tetragon.outPath)
nix path-info --store https://cache.nixos.org -rSh "$out" | grep -E -- '-go-|tetragon'
```

### Expected behaviour

No reference to `go` in the output; closure roughly halved.

### Relevant log output / analysis

The package uses `stdenv.mkDerivation` with `go` in `buildInputs` and builds the binaries via `make`, without `-trimpath`. The GOROOT store path is therefore embedded in `bin/tetragon` and `bin/tetra` (grepping both binaries for the store hash of `go` finds it; `nix why-depends` shows the direct reference).

Suggested fix:

```nix
env.GOFLAGS = "-trimpath";
disallowedReferences = [ go ];
```

Tested on nixos-26.05 (tetragon 1.6.0) via `overrideAttrs` adding `GOFLAGS = "-trimpath"` to `env`: closure 243.1 MiB, no `go` path in `nix path-info -r`, the store hash no longer appears in either binary, and `tetragon --help` works. That exact build is now running as a systemd service with a kprobe TracingPolicy loaded and reporting events. I have not rebuilt 1.7.1 with the change.

### Additional context

Disclosure: I used an LLM-based assistant (Claude Code, Claude Opus 5) to investigate the closure, test the fix and draft this report. I reviewed the measurements and the text before submitting.

### Notify maintainers

@gngram @RoGreat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562854
