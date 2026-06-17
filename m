From: "bkaney" <bkaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 20:10:11 +0000
Message-ID: <532525.c4734784977@nixpkgs.nixlore.dev>
In-Reply-To: <532525@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#issuecomment-4734784977
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed in the latest force-push.

- Added `versionCheckHook` via `nativeInstallCheckInputs` and enabled `doInstallCheck`, so the installed `rh` binary is smoke-tested for the packaged version.
- Fixed the eval failure from `meta.changelog` by using `finalAttrs.version`.
- Kept the upstream Cargo test coverage enabled with `cargoTestFlags = [ "-p" "rh-cli" ];`. The upstream repo has CLI integration tests under `apps/rh-cli/tests` and broader crate tests under `crates/*/tests` for FHIRPath, CQL, validation, FSH, VCL, packaging, and codegen.
- Rebuilt the branch as two clean commits, both with `Assisted-by: OpenAI Codex` trailers.
