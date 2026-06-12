From: "satstack" <satstack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] albyhub: 1.22.2 -> 1.23.0
Date: Fri, 12 Jun 2026 17:12:54 +0000
Message-ID: <531083.c4693535033@nixpkgs.nixlore.dev>
In-Reply-To: <531083@nixpkgs.nixlore.dev>
References: <531083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531083#issuecomment-4693535033
X-GitHub-Login: satstack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add a small `passthru.tests.startup` smoke test for `albyhub`.

The test starts the packaged `albyhub` binary with temporary state, disables automatic account linking, and waits for the HTTP server startup log line. This gives future update PRs a lightweight package-level runtime check without enabling the much heavier upstream LDK test suite.

## Things done

- Added `albyhub.passthru.tests.startup`
- Formatted `pkgs/by-name/al/albyhub/package.nix`

## Testing

- [x] `nix-build -A albyhub.passthru.tests.startup`
- [x] `nixpkgs-review wip --no-shell`

Note: `nixpkgs-review wip --no-shell` completed but reported no impacted package builds for this passthru-only change; the direct `passthru.tests.startup` build is the relevant validation.
