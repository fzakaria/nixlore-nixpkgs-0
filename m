From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: replace gnu parallel with xargs for paralellism
Date: Wed, 01 Jul 2026 13:16:23 +0000
Message-ID: <537418.r4609340965@nixpkgs.nixlore.dev>
In-Reply-To: <537418@nixpkgs.nixlore.dev>
References: <537418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537418#pullrequestreview-4609340965
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the NixOS `services.ollama` model loader unit to avoid depending on GNU Parallel by switching the concurrent `ollama pull` implementation to `xargs` with a job count derived from `nproc`, reducing closure dependencies.

**Changes:**
- Remove `pkgs.parallel` usage from the model loader script.
- Add `nproc` and `xargs` as explicit script tools and use them to parallelize `ollama pull` invocations.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
