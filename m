From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 19 Mar 2026 15:26:31 +0000
Message-ID: <501334.r3975950888@nixpkgs.nixlore.dev>
In-Reply-To: <501334@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#pullrequestreview-3975950888
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR refactors the `mpich` Nix derivation to reduce downstream closure sizes by splitting build-time vs runtime artifacts into distinct outputs, and removes an outdated Fortran>=10 workaround.

**Changes:**
- Add `bin` and `dev` outputs and move MPI compiler wrapper binaries into `dev`.
- Adjust `sysconfdir` to point at the `dev` output (for compiler wrapper config).
- Attempt to break cross-output reference cycles by stripping embedded store-path references from selected artifacts.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.

You can also share your feedback on Copilot code review. [Take the survey](https://www.surveymonkey.com/r/XP6L3XJ).
