From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm-ce: bump versions and fix hash generator
Date: Wed, 19 Aug 2026 17:08:07 +0000
Message-ID: <553693.c5345470950@nixpkgs.nixlore.dev>
In-Reply-To: <553693@nixpkgs.nixlore.dev>
References: <553693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553693#issuecomment-5345470950
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! I reviewed this with AI assistance (Claude Code Fable) — findings below were verified by hand where noted.

**Verification results (all good):** all 12 sha256 hashes match upstream's published checksums, all URLs exist, all platforms are intact, and the odd-looking asset names (`jdk-25i2-25.0.4`, `graalnode24`, `graalpy3.12`) are genuine upstream naming.

A few things worth addressing before merge:

### 1. `update.sh`: GitHub API failures exit completely silently

`gh_api` is `curl -fs` and the assignments (lines 73, 75, 107) run under `set -e`, so the new `die()` helper is unreachable for the most likely failure modes: an unauthenticated run hitting the 60/hr rate limit (403), a network blip, or a typo'd `VERSION` all abort with exit 1 and zero output. `resolve_tag` also can't distinguish "rate limited" from "tag doesn't exist". Suggested fix: `|| die "GitHub API request for ... failed"` on those three call sites (or `-sS` instead of `-s`).

### 2. The bump silently switches graalvm-ce to a different release train

25.0.2 came from the JDK-version train (tag `jdk-25.0.2`, version = Java version); 25.2.4 is the GraalVM innovation train ("GraalVM Community 25 Innovation 2 (graal 25.2.4, jdk 25.0.4)"). So `graalvm-ce.version` changes meaning: it now says 25.2.4 while `bin/java -version` reports JDK 25.0.4, and the changelog line "25.0.2 → 25.2.4" implies a JDK jump that didn't happen. Also, `verlte` now ratchets on the new numbering: if upstream ever resumes `jdk-25.0.x` CE releases (e.g. a security fix `jdk-25.0.5`), the updater sorts 25.0.5 < 25.2.4 and reports "up-to-date", silently missing it.

To be fair, no `jdk-*` tag has appeared upstream since 25.0.2, so the switch looks unavoidable — but it deserves an explicit callout in the commit message as a versioning decision, not just "bump".

### 3. ~13 native-image consumers rebuild, but only aarch64-darwin was built

`buildGraalvmNativeImage` defaults to `graalvm-ce`, so babashka, clj-kondo, clojure-lsp, jet, mvnd, etc. all rebuild against a compiler jumping from the 25.0 LTS line to the 25.2 innovation line — a category that has broken on GraalVM bumps before (e.g. via the experimental `-H:*` flags the builder passes). Could you build at least one representative Linux consumer (e.g. `clj-kondo` or `babashka`), or run `nixpkgs-review`?

### 4. `update.sh:100`: the graalvm-ce asset pattern has no version anchor

It's the only one of the five patterns where the "anchoring the version right after `-community-`" safeguard from the comment doesn't apply, and jq's `first()` takes API asset order. Real precedent: vm-22.3.1 shipped `graalvm-ce-java11-*` and `graalvm-ce-java17-*` side by side — in that situation the script would silently record whichever asset GitHub lists first, potentially a different JDK per platform. Related: the `graalnode(js|[0-9]+)` / `graalpy[0-9.]*` patterns accept any embedded runtime major (this PR moves graalnodejs to Node 24 with no version signal). Hypothetical today, but worth a comment or preferring the highest-versioned match.

### Optional cleanups

- `update.sh:107`: the default path fetches `releases/latest` (whose JSON already contains `.assets`) just to read `.tag_name`, then re-fetches the identical document; the `VERSION` path does the same via `resolve_tag`. That's 2–3 unauthenticated API calls per product where 1 would do, compounding finding 1.
- `update.sh:153`: the release JSON already carries a populated per-asset sha256 `digest` field, yet the script downloads each multi-hundred-MB tarball via `nix-prefetch-url` just to hash it. Reading `.digest` and converting with `nix-hash --to-base32 --type sha256` would eliminate the downloads (trade-off: prefetch doubles as a download smoke test and seeds the local store).
