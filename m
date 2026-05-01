From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 21:01:25 +0000
Message-ID: <514587.rc3175207606@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3164150206@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3164150206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175207606
X-GitHub-Login: emilazy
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

I really appreciate you taking the time to give such a thoughtful comment, @ethancedwards8; thank you. I’ll try to do justice to it and the other matters raised in this thread in response.

I want to say, first off, that it is absolutely the intention of this policy to **fully prohibit vibe coding**, in the sense of getting an LLM‐based AI tool to do all the work without review and submitting it without understanding or learning anything, and that we also completely agree that **acting as a proxy passing reviews unthinkingly back and forth to LLMs is not acceptable**. Those get to the heart of [“extractive contributions”](https://llvm.org/docs/AIToolPolicy.html#extractive-contributions), and immediately mitigating those by ruling out cases that we believe are obviously unsuitable for FOSS contributions is our primary objective with this policy.

We agree that the social contract of genuine interaction and learning is important, and a significant part of what we want to address here. While disclosure is the foundation of the policy, I think the rules around accountability are the critical ones. I would say the core part of the policy is this:

> Everyone who submits a contribution to Nixpkgs is responsible for it, regardless of the use of automated tooling. Before submission, they are expected to establish a reasonable level of understanding of the contribution and belief in its correctness. Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately.

Someone who has vibe‐coded a package without learning anything about Nixpkgs won’t have reached a reasonable level of understanding, won’t be able to perform the required review of the LLM output, and won’t be able to appropriately answer questions about it or respond to feedback; it’s true that these are somewhat subjective requirements to judge, but we thought they were important enough to include anyway.

The case of being a proxy ferrying reviews back and forth to the same tool that produced a contribution in the first place is why we’ve included PR reviews and comments as covered contributions with the same expectation of disclosure and responsibility; the requirements to review and understand what you’re submitting and to be able to handle questions and feedback about it appropriately apply equally to further communication on a PR as they do to the original submission, and are intended to require people to genuinely engage and put work into their communication, rather than forwarding things on to an LLM that won’t learn for the next PR. (Overall, I would say that code should be treated as a form of communication in itself, hence the policy treating it uniformly with comments and reviews.)

That said, we ought to at least take a look at clarifying the wording here to make the requirements clearer, and this kind of dynamic is very much an area where we expect there may be the need for further revision and refinement – we don’t think that the initial rules here necessarily guarantee that appropriate oversight and engagement is taking place, and it’s certainly not the case that the policy is intended as an endorsement of every contribution that meets its minimum requirements. 

---

On ethics: We by no means want to dismiss the social or ethical concerns people have here. There are some things that we can easily near‐unanimously agree are ethically unacceptable (e.g. harassment, submitting malicious code). The hard cases, of course, are where there’s significant division. For an example, there are many strong and well‐reasoned arguments that non‐Free software is unethical, but they’re far from universally accepted. We have community members who prefer to absolutely minimize their exposure to non‐Free software, community members who are completely fine with it, and community members who don’t have a strong opinion one way or the other or even feel conflicted about it (as a `lib/licenses.nix` maintainer who is not infrequently being a FOSS pedant on PRs, and a member of the Darwin team who daily drives Nix on macOS, I am familiar with this dissonance).

We have an essentially pragmatic policy that splits the difference as a result: community values encode our [preference for FOSS, but support for users’ need for non‐Free software](https://nixos.org/governance/#community-values-choice) explicitly; we allow arbitrary non‐Free packages, but we ensure that they are appropriately labelled, and only build packages with FOSS licences on Hydra.

That seems to work quite well in practice for our diverse, pluralistic community, but it’s not a fully settled issue (e.g. recurring discussions about building non‐Free software on Hydra), and some will consider it an unacceptable ethical compromise and be unwilling to contribute to or use Nixpkgs as a result.

I don’t mean to trivialize this or say that a stronger stance would inherently be unwarranted; GNU considers it a serious enough ethical issue that projects like Guix don’t package or recommend non‐Free software. But I think it would be fair to say that there’s no single “Nixpkgs stance on non‐Free software” as a result; our policies and norms in that regard, as with many others, are there to ensure that people with different views on the topic can work together while respecting each other’s positions and boundaries. (Which, I realize, may not be possible or desirable for every matter.)

There are, of course, many differences between non‐Free software and generative AI; I only mean to analogize them here insofar as they are both things relevant to Nixpkgs that many people consider deeply ethically fraught. One of the biggest differences is that non‐Free software has been around for a very long time; it’s more conceivable that the community’s views on generative AI will converge over time than for an issue that has existed since the 1980s.

---

We know that no matter what policy we start with, it wouldn’t be many people’s ideal, but we think that the vast majority of people will prefer some policy over none, and will agree that the things the proposed policy rules out are harmful to Nixpkgs. We want to approach this iteratively by starting with a baseline that rules out the cases that are most clearly unacceptable and ensures people are informed about the provenance of a contribution before engaging with it, but we don’t intend to set an immutable policy and then wash our hands of any problems that remain once it’s in place.

A lack of consensus doesn’t necessarily mean that action shouldn’t be taken; as we said in the original PR message, we are open to making judgement calls for the good of Nixpkgs as necessary, but we hope that setting basic principles for how people are expected to engage will help establish a foundation for further consensus and community discussion here, and that the experience with the resulting dynamics and enforcement will help us when considering the potential for further changes to address subtler or more controversial cases.
