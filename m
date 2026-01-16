From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Fri, 16 Jan 2026 04:20:08 +0000
Message-ID: <480141.c3758071850@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3758071850
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3754837712


The failure in `manual-nixpkgs-tests` isn't caused by this PR, but this PR **exposes** a pre-existing issue already present on `master`.

**What it is:**
The test validates that `doc/manpage-urls.json` contains no broken links, so it necessarily performs live HTTP requests.

**What's broken:**
The test is already broken on `master`; this usually goes unnoticed because CI has a cached successful build. Bumping the CI-pinned nixpkgs forces a rebuild, which reveals the failure. The same failure reproduces locally (even on `master`) when there is no cache hit, e.g.:

```
nix-build doc -A tests
```
or
```
nix-build ci -A manual-nixpkgs-tests
```

**Specific error:**
A network timeout while checking: https://www.gnu.org/software/coreutils/manual/html_node/cat-invocation.html

This URL is listed in `doc/manpage-urls.json`:
https://github.com/NixOS/nixpkgs/blob/8807adf8510b34c9ea9e962accfbe057ed735fce/doc/manpage-urls.json#L8

**Broader issue:**
The test can get out of sync with *its own cached builds*, so unrelated changes can suddenly surface latent failures. This is particularly confusing when the PR itself does not touch `doc/manpage-urls.json`.

**Immediate actions:**

* The test should catch and report unexpected network errors, instead of crashing.
* CI should probably not run this test as-is; it is inherently flaky and it's already failing on `master`.

**Longer-term consideration:**
We may want to move this check to `maintainers/scripts` or run it ad-hoc under docs maintenance, rather than as a CI-blocking derivation. That discussion should probably happen in a separate issue with the docs maintainers.
