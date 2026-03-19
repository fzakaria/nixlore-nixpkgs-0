From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 19 Mar 2026 16:18:04 +0000
Message-ID: <501334.r3976331998@nixpkgs.nixlore.dev>
In-Reply-To: <501334@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#pullrequestreview-3976331998
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR restructures the `mpich` derivation to better split build-time vs runtime artifacts into separate outputs, aiming to reduce downstream closure sizes and remove an obsolete Fortran workaround.

**Changes:**
- Add `bin` and `dev` outputs and move MPI compiler wrapper binaries into `dev`.
- Configure `sysconfdir` to land in `dev` and improve output splitting for docs/man.
- Remove the legacy Fortran >= 10 `-fallow-argument-mismatch` workaround and add `remove-references-to` cleanup to avoid output reference cycles.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.

You can also share your feedback on Copilot code review. [Take the survey](https://www.surveymonkey.com/r/XP6L3XJ).
