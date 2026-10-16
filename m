From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] angie: 1.12.2 -> 1.12.3
Date: Fri, 16 Oct 2026 17:01:42 +0000
Message-ID: <574911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574911
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #573705 to release-26.05.

1.12.3 is a bugfix-only maintenance release. All 11 entries in upstream `CHANGES` for it are bugfixes, there are no security fixes, and there are no breaking changes. `release-26.05` currently ships 1.12.2, so this brings the branch up to the same patch level as master.

The cherry-pick changes only `version` and the source `hash` in `pkgs/servers/http/angie/default.nix`. This branch's own `meta` (`homepage`, `maintainers`) is unchanged.

Built and tested on x86_64-linux from this branch. It is a real rebuild rather than a cache hit, since this branch's `pkgs/servers/http/nginx/generic.nix` predates master's dynamic-module support, so angie built to a fresh store path with both local patches applied. `nix-build -A angie.passthru.tests` then built all three tests, 64 `must succeed` steps across them and 0 failures, with the three VM runs finishing in 7.46 s, 9.45 s and 9.88 s. The load-bearing check `jq -e '.angie.version' | grep '1.12.3'` passed, as did the HTTP/3 200 and HTTP/3 404 assertions. No `Test failed`, no `FAIL` and no `Traceback` in the transcript, and the `[error]` lines are nginx logging the deliberate 404s and refused upstreams that the tests count.

**AI assistance.** The cherry-pick and the test runs are the submitter's. This text was drafted with Hermes Agent (deepseek-flash) and reviewed by the submitter before posting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574911
base-commit: 06889e34c1c7f6c74ed1126100919007f8dd86ac
