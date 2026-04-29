From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 21:02:58 +0000
Message-ID: <514587.rc3164150206@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3164150206
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
>  
>  Please don't blow up situations where progress is happening but is merely not going fast enough for your tastes.
>  Honking in a traffic jam will not make you go any faster.
> +
> +# Automation/AI policy

Hi folks,

TL;DR: We probably shouldn't allow LLM-usage for the vast majority of contributions

I think something that folks in this issue are missing is the social component of open source software development. I'm assuming the vast majority of contributors to Nixpkgs are hobbyists or volunteers who are looking to give-back to the community/open source or learn more about Nix and its workings. While there are probably some folks who are paid to work on Nixpkgs in some capacity, I imagine it is a very, very, very small fraction of the total contributor base. Essentially, NixOS/Nixpkgs is not a production codebase and there are not economic incentives for most people to work on it efficiently.

By the way, this comment applies to code generation tools and not accessibility tools, which I fully support for obvious reasons.

But there's a social contract that we all accept when making contributions to a project or reviewing contributions: code in exchange for knowledge. If I make the (honest) effort to write code and contribute it to a project, I deserve to be corrected and taught if I make a mistake (through reviews, CI, documentation, etc.). Likewise, reviewers deserve an honest attempt to address the feedback and improve their contributions (present and future). By other people investing time in reviews to my code, they are investing in me and my future development and contribution to Nixpkgs. When I invest my (rare) time into someone's review, I am investing in them being future contributors and in their learning. This is why open source works.

LLMs short-circuit this social contract. LLMs do not learn. When someone submits a vibe-coded contribution to initialize a package, they are probably just going to feed your review straight back into claude code/codex/cursor/whatever and push the PR without any second thought (especially for one-off/drive-by contributions). The human will have learned and accomplished nothing except burning tokens. I personally will not tolerate this and will refuse to engage with contributors who are known to do this.

At the end of the day, contributing to Nixpkgs is not hard. It does not take a genius to figure out how to copy a template and change some lines. But there is real learning that occurs for a human that is reviewing and responding to feedback (be it created by a human or by deterministic CI). If you are unwilling to learn to do this yourself and learn, do we as a community really want you as a contributor or your code? I don't think so. You'll just make more work for me and other people who do understand and care later on.

Advocates of allowing LLM generated contributions may cite increased productivity and spending less time on contributions as a reason to allow these tools. I disagree. The vast majority of contributors are not being paid to work on Nixpkgs. There's not an economic (only time) incentive for us to work faster. We don't report to any shareholders or managers. If someone wants to spend less time on Nixpkgs, then they should do less, not do more lower-quality work. We have enough work to sort through as it is. 

That being said, I do think LLMs can be used properly for experienced contributors making certain kinds of changes. Like mentioned in another thread, tedious tree-wide changes can be easily made with LLMs in a way that deterministic tools struggle with. I think this is a perfectly practical use case (although deterministic solutions are preferable for environmental, ethical, and legal reasons). I think properly disclosing usage is important and appropriate here, too.

I am not staunchly anti LLM. I will be working for an AI company this summer. I use AI coding tools for my job (I do not use them for open source, school, or pet projects). For better or for worse, "AI" coding is probably here to stay (whether through local models, frontier labs, or otherwise). Programming and open source more broadly will change. It is what it is. But LLMs are not the solution to every technical problem. There is real value is learning, building experience, and the social aspect of open source. Let's not lose that for some perceived productivity gains and to gain lazy code that will ultimately become someone else's responsibility.

Of course, there are also a litany of [environmental](https://spectrum.ieee.org/state-of-ai-index-2026), [copyright](https://www.quippd.com/writing/2026/04/08/ai-code-is-hollowing-out-open-source-and-maintainers-are-looking-the-other-way.html), [ethical](https://hai.stanford.edu/news/covert-racism-ai-how-language-models-are-reinforcing-outdated-stereotypes), [legal](https://www.nytimes.com/2025/09/05/technology/anthropic-settlement-copyright-ai.html), etc. concerns as well. Let's not forget about those. Do we want to be a part of this? Maybe we do. Maybe we don't.

Just food for thought.
