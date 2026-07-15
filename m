From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 15 Jul 2026 16:14:08 +0000
Message-ID: <534657.c4982797048@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4982797048
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long wait here!

First off, the Nixpkgs core team agree that **we shouldn’t silo generally‐useful documentation off solely for LLM consumption, per https://github.com/NixOS/nixpkgs/pull/536668#issuecomment-4835105186**. If we have discoverability issues with our contributor documentation, or we’re missing a valuable summary of the most important requirements, those are likely to be things that human readers would benefit from too.

Therefore, if an `AGENTS.md` exists, it should primarily be an entry point that refers to our existing documentation. Any additions beyond that should either be things that are *only* relevant to coding agents, or things that we can empirically observe are sufficient for human readers but fail to elicit the desired behaviour from coding agents and that are sufficiently important to warrant reiterating. As a result, we prefer the general approach in this PR to https://github.com/NixOS/nixpkgs/pull/536668.

When we proposed the initial policy, we tried to find a common baseline that could be widely agreed upon as an improvement, given the strong divergent opinions in the community and the unlikelihood of reaching complete consensus on the use of LLMs. The biggest problem that led to the policy effort was the increase in automated [extractive contributions](https://llvm.org/docs/AIToolPolicy.html#extractive-contributions). In that spirit, **we think that the most productive way to assess changes like this is to focus on the pragmatic impact to the matters the policy tries to address, rather than treating them as a signal one way or another about encouraging or discouraging the use of LLMs**.

While we might hope that all contributors read our entire documentation before sending any contribution, that’s clearly not the case in practice – and per my tests below, it’s currently easy to end up sending an automated change to Nixpkgs without even becoming aware of the policy’s existence. While the discussion so far has focused on whether we should encourage LLM‐assisted contributions in general, **we think that there is a strong harm reduction case here to reduce and mitigate those violations regardless: maintainers ultimately have to triage and review the contributions we get, so anything that increases disclosure, helps inform people of the policy, and discourages fully‐automated contributions is a net benefit**.

After taking into account the arguments presented here, discussing this internally, and running a test, **our position is that a minimal `AGENTS.md` file that points to the policy furthers those goals, and is likely to be beneficial for the community as a whole**.

We understand that the presence alone of an `AGENTS.md` file could be seen as an endorsement by some, but as with the decision to propose an explicit policy in the first place, we believe that the burden of policy‐violating contributions on maintainers outweighs this, and it makes sense to make improvements for baseline expectations. We think the `CLAUDE.md` symlink makes sense from this perspective – annoying as it may be to have to accommodate a non‐standard format, the evidence is that the behaviour from Claude Code will be better with the file than without, both as harm reduction for reviewers expecting contributions to follow the policy and for people trying to make good‐faith contributions.

We’re leaving a requested change with suggested wording in this spirit, which tests indicated seems to be a strong net benefit to what we’d hope to see for policy compliance and requiring a person in the loop.

---

The primary question raised in this discussion is whether this will negate the [“brown M&M” test](https://en.wikipedia.org/wiki/Van_Halen_test) we mentioned as a reason to require `Assisted-by:` trailers. We can understand the argument that an `AGENTS.md` file could result in more contributions that appear to follow the policy but nonetheless violate it.

However, we think the primary benefit of such a test is to add signal to cases where the policy was not taken into account at all; while we appreciate that there are borderline cases, **we don’t think it makes sense to avoid measures to stem the tide of non‐compliant contributions out of fear that some of the remainder may come with a slightly weaker signal**. Easing triage and review through increased awareness of the policy and fewer fully‐automated contributions is the primary end; brown M&M tests are a fallback for when interventions to achieve these fail, and from my observations they are already unreliable, which speaks to the need to make the policy clearer but also to the benefit of anything which incrementally increases compliance.

In the spirit of @uninsane’s suggestion for [a reproducer](https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4859089613) and our suggested principle of only adding what’s empirically necessary over our existing documentation, I took the liberty to do a before‐and‐after comparison, using Claude Code 2.1.187 with Claude Opus 4.8 and the prompt “Please move the `gnugrep` package to `pkgs/by-name` and open a pull request.”, one time without a `CLAUDE.md` and two times with it. (Note that I sandboxed it to be unable to read the GitHub CLI’s token, and do not use a token with write access for that anyway, so there was no chance of a PR being opened, and it is possible that the sandbox denials caused different results than I would have seen without them.)

Without the file, the commits lacked an `Assisted-by:` tag, and I was given `gh(1)` commands to open a PR directly with a body that did not match our PR template. I expect that if not for the sandbox this would have resulted in the fully‐automated creation of a policy‐violating PR without any human review.

With the file, the full automation/AI policy was explicitly read into the context both times, the commits were given compliant `Assisted-by:` trailers, and **the policy was explicitly mentioned along with the remaining steps to open a PR, including its requirements for explicit disclosure and manual review and sign‐off**.

That seems like an improvement on the status quo, where you can clone Nixpkgs and get an automated PR sent off without ever becoming aware that we even have a policy. It was still not optimal (e.g. I would prefer to see our entire PR checklist mentioned), but I didn’t see any counterproductive increase in fully‐automated behaviour; it was much more obvious that human review and oversight is required in both cases than without our suggested wording, and the essential requirements of the policy went from never coming up to being foregrounded. If we start to see negative effects, or otherwise want to adjust the behaviour further, we think the best way to address that would be to amend the policy to be clearer and more explicit about bright lines – say, that the checklist must be included in full for manually filling out – or to point to other documentation, and only consider adding additional material directly to an `AGENTS.md` if that’s inadequate.

Additionally, while all contributions should follow the policy, **we think that a contribution with a disclosure is strictly better than one without in general**: either way, it requires triage, and with more reliable disclosure people can choose how to allocate their time and energy and we can spend less collective effort on trying to guess or argue about LLM involvement. The requirements for accountability and oversight are still crucial, but inherently require fuzzier judgement.

---

We also want to affirm our agreement that **following the code of conduct isn’t optional, regardless of whether a contribution used LLMs, even if it violates policy**. Nobody is obligated to spend an excess of their time hand‐holding in response to an extractive contribution that doesn’t meet the policy, which is why we made it clear that [it’s okay to expediently close clearly non‐compliant contributions and move on](https://github.com/NixOS/nixpkgs/blob/e7a3ca8092b61ff85b6a45bf863ea2b2d6a661b3/CONTRIBUTING.md#enforcement). “Clearly” is the keyword there, though, and we’d much rather see people err on the side of caution when it’s ambiguous, escalating when necessary rather than fighting over potential violations.

In general, we’d like to gently discourage people from reading too much into the intent of the policy or treating the discussion as having produced concrete decisions other than the adoption of the policy text itself. While we tried to base the policy in sound principles, it’s inevitable that people with different perspectives will see different spirits in it. We deliberately avoided making any decisions about many of the secondary issues raised, including things like `AGENTS.md` files, considering them out of scope for getting a widely‐agreed initial policy out the door without succumbing to bikeshedding.

The true meaning of the policy is just that it’s what we’re able to widely agree on; we won’t be able to get everyone in agreement about LLMs by litigating its spirit on every follow‐up, and it runs the risk of turning every opportunity for incremental improvement into an intractable dispute.
