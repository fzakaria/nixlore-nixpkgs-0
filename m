From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghui: vendor package-lock.json and auto-regenerate via nix-update
Date: Sat, 09 May 2026 11:44:55 +0000
Message-ID: <518359.r4257725708@nixpkgs.nixlore.dev>
In-Reply-To: <518359@nixpkgs.nixlore.dev>
References: <518359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518359#pullrequestreview-4257725708
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR fixes `ghui`’s `npmDeps` fixed-output derivation build failure caused by `SSL_CERT_FILE` being set to a dummy path under fetcher-v3, which breaks the `npm install --package-lock-only` step executed in `npmDeps.prePatch`.

**Changes:**
- Add `cacert` to `npmDeps.nativeBuildInputs` so its setup hook exports a valid `SSL_CERT_FILE` during the `npmDeps` build.
- Update `npmDeps` hash to match the output produced by a clean build with the corrected TLS environment.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
