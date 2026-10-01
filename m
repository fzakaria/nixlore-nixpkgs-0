From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-containerregistry: 0.22.0 -> 0.22.1
Date: Thu, 01 Oct 2026 05:55:21 +0000
Message-ID: <559981.r5375480928@nixpkgs.nixlore.dev>
In-Reply-To: <559981@nixpkgs.nixlore.dev>
References: <559981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559981#pullrequestreview-5375480928
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM — verified on the PR head (`8398901`).

**Build & packaging**
- `nix-build -A go-containerregistry` → exit 0, store path `/nix/store/vpgyp89r7na2xs30d5qyqja935k6pvf1-go-containerregistry-0.22.1` matches the one in the PR description, so the src hash is correct; `installCheckPhase` passed.
- The ldflags targets still exist upstream at v0.22.1 (`pkg/v1/remote/transport.Version`, `cmd/crane/cmd.Version`); `crane version` and `gcrane version` both print `v0.22.1`.
- `out`/`crane`/`gcrane` outputs and the bash/fish/zsh completions for both binaries are installed.

**Image smoke test (built binaries)**
- read-only `crane digest` against docker.io
- `crane pull` to a tarball, then `crane push` into a local `crane registry serve`
- `crane copy` registry-to-registry: digest preserved (`sha256:5e2309...`)
- `crane ls` / `crane manifest` / `crane config`, and `crane validate` (`--remote` and `--tarball`) → PASS

**Impact**
- Rebuild scope is just `crane`, `gcrane`, `go-containerregistry`; nixpkgs-review built `crane` on x86_64-linux.

Upstream v0.22.1 is the latest tag and carries two SSRF hardening fixes plus sha512 digest support, so it is worth picking up.

_Reviewed with assistance from an AI agent (OpenCode / DeepSeek V4.1 Flash); the build and runtime checks above were run locally._

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
