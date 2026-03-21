From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandbox-runtime: init at unstable-2026-01-11
Date: Sat, 21 Mar 2026 22:47:35 +0000
Message-ID: <466385.c4104703679@nixpkgs.nixlore.dev>
In-Reply-To: <466385@nixpkgs.nixlore.dev>
References: <466385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466385#issuecomment-4104703679
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dwt, thanks for working on this! I'm interested in using `sandbox-runtime` with `claude-code` on NixOS and would like to help move this forward.

Is this PR still actively pursued? I'd be happy to help with updates and testing.

A few observations from reviewing the current state:

**Upstream now has official releases** — since this PR was opened, the upstream repo has started publishing tagged releases (up to [v0.0.42](https://github.com/anthropic-experimental/sandbox-runtime/releases/tag/v0.0.42) as of 2026-03-12). This means:
- The `version = "unstable-2025-11-29"` and pinned commit can be replaced with a proper versioned source (e.g. `v0.0.42`)
- Your upstream issue https://github.com/anthropic-experimental/sandbox-runtime/issues/56 is effectively resolved

**Testing** — regarding your question about the test suite: tests that require network access (e.g. requests to `example.com`) will never work inside the Nix build sandbox, which blocks all network access by design. The common approaches in nixpkgs are:
- Set `doCheck = false` for the build-time tests and instead add a `passthru.tests` that exercises the `srt` binary in a NixOS test (e.g. verifying `srt --help` works, or a basic sandbox invocation). This is the most practical path here since both unit and integration tests seem to rely heavily on network and OS sandbox primitives that conflict with the Nix build sandbox.
- If some tests are purely logic-based and don't need network or OS sandboxing, you could selectively run those with `doCheck = true` and filter out the rest (e.g. via `bun test --filter`).
- For Darwin, `__impureHostDeps` for `/usr/bin/sandbox-exec` is the right idea but requires the user to pass `--option extra-allowed-impure-host-deps "/usr/bin/"` which makes Hydra builds impractical. Better to skip Darwin tests in the build and rely on `passthru.tests`.

**`meta.description`** — multi-line descriptions are discouraged in nixpkgs (the guideline is "just one sentence" per `pkgs/README.md`). The first sentence works well as `meta.description`, and the rest could move to `meta.longDescription`.

**`maintainers = [ ]`** — you should add yourself here if you intend to maintain the package.

**Runtime dependencies** — `ripgrep`, `bubblewrap`, and `socat` are in `buildInputs`, but `buildNpmPackage` does not wrap runtime dependencies into `PATH` automatically. They should be wrapped via `wrapProgram` in `postInstall` (similar to how the `claude-code` package handles `bubblewrap` and `socat` — see `pkgs/by-name/cl/claude-code/package.nix`).

Let me know if you'd like to continue working on this — happy to collaborate or pick it up if you're busy.
