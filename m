From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix strictDeps regressions surfaced by GNOME ISO build
Date: Sat, 30 May 2026 11:51:46 +0000
Message-ID: <517385.c4582740033@nixpkgs.nixlore.dev>
In-Reply-To: <517385@nixpkgs.nixlore.dev>
References: <517385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517385#issuecomment-4582740033
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed the diff — the strictDeps fixes look correct: build-time tools are moved to `nativeBuildInputs` (`python3`, `gjs`, `protobuf` for `protoc`, `glib`/`rpcsvc-proto` for codegen), and the `nativeCheckInputs` → `checkInputs` changes for `gtest` are right since it's linked into the test binaries (host platform).

I tried to build-verify locally but couldn't get a meaningful result: the branch is currently ~15k commits (~26 days) behind `master`, so its dependency closures are no longer in the binary cache and every target cascades into large local rebuilds. Could you rebase onto current `master`? That'll both resolve the cache misses for reviewers and let Hydra build it cleanly.

Disclosure: reviewed with the assistance of an AI agent (Claude Code, claude-opus-4-8); this is a code review only — I did not complete a local build.
