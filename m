From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Thu, 16 Jul 2026 18:17:40 +0000
Message-ID: <534657.r4716521220@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#pullrequestreview-4716521220
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am mostly neutral on LLM use, although I lean toward regulating it rather than rejecting it. I understand the concerns raised here: an `AGENTS.md` can be seen as endorsing LLM contributions, it could attract more low-effort submissions to a project already limited by review capacity, and if agents add the disclosure trailer automatically, it becomes a weaker sign that the contributor personally read the policy. There are also broader concerns around copyright, environmental impact, and free software. I agree that adding files to the root of the repository sends a message, so this is not just a technical choice.

However, I think this PR should be judged mainly against the policy Nixpkgs currently has. Whether LLM contributions should be banned is an important but much larger discussion. The policy itself says that allowing disclosed LLM use should not be understood as an endorsement. A minimal file pointing agents to that policy does not need to be an endorsement either.

The core team's test (one run without the file and two with it, in a sandbox) gives us some evidence. Without the file, Claude created commits without the required disclosure and provided commands for opening a fully automated, non-compliant PR. With it, Claude read the policy, added the required trailer, and mentioned the need for disclosure and human review. This does not guarantee correct behavior, but it is an improvement over the current situation, where a fully automated PR can be submitted without the policy ever entering the picture.

Based on this, I support a minimal `AGENTS.md` with the core team's suggested wording. It should mainly point to the existing policy and human-oriented documentation, without becoming a separate contribution guide for LLMs.

---

As a follow-up, an `AI-assisted` label could be added automatically when an `Assisted-by:` trailer is present. Reviewers who do not want to review these contributions could then filter them out, making disclosure more useful in practice.

I am much less comfortable with `CLAUDE.md`. I strongly dislike having a proprietary, non-standard filename in the root of a free-software project, and Anthropic should support the shared `AGENTS.md` convention. Still, if a symlink is enough to make Claude read and follow the policy, I can accept it as a compatibility workaround that should be removed once Claude supports the common format.

---

Nobody should be encouraged or required to use these tools, and nobody should be required to review their output. I understand why some contributors do not want Nixpkgs to support them at all. But under the current policy, a minimal `AGENTS.md` seems more likely to reduce the burden on reviewers than to increase it.

Reviewed-by: iamanaws <iamanaws@users.noreply.github.com>
