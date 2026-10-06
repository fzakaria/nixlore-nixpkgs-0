From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: avoid linux-headers in closure
Date: Tue, 06 Oct 2026 17:07:34 +0000
Message-ID: <532581.r5432001020@nixpkgs.nixlore.dev>
In-Reply-To: <532581@nixpkgs.nixlore.dev>
References: <532581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532581#pullrequestreview-5432001020
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux, applied to a7868a727837:

- The reproducer from the description: before, the runner's closure contains `linux-headers-static-7.2` (309.8 MiB); with this PR it does not (302.6 MiB). All 12 `security-wrapper` binaries are byte-identical before and after (sha256); the only output change is the removed `nix-support/propagated-build-inputs`.
- `nixosTests.wrappers` passes with the PR applied, and the test machine's system has no `linux-headers-static`.
- `wrapper.nix` is unchanged on master since this PR's base, and the PR merges cleanly onto master at aa8de5592bbb.

Could a committer merge this into staging-nixos?

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>
