From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 26 Jul 2026 02:26:27 +0000
Message-ID: <535735.c5081616609@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5081616609
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TLDR: What _could_ potentially work, but still is a stretch, is to start recording the LD cache in the binaries, discard the glibc patch, and start testing the approach by moving the look-up logic into an `LD_AUDIT` plugin.
> 
> The above will not necessarily be enough for me to support your effort, but might be sufficient that I step away.
> 
> Reviewers in the previous PRs make it abundantly clear that no `ld.so` patch is going to be merged on an opt-out basis without going through upstream first.[^0]
> 
> [^0]: Side note: glibc people seem to be waiting for the FSF to judge how they should approach "ai" contributions, but I am regardless uneasy about what impression they might get about the entire nixos `ld.so` affair depending on presentation
> 
> We were much more likely to merge the original patch in 2022, when we had a maintainer around who demonstrated they are capable of designing and implementing this solution, despite not necessarily being an expert in the glibc codebase. Charitably, we haven't much data to reason about what expertise authoring this PR has helped Domen to amass.
> 
> The original patch wasn't not-merged due to any technical reasons, but due to fear of myopia caused by our treating directly a symptom without having talked to glibc maintainers who could potentially better recognize the cause; due to lack of a higher-level and longer-term vision (incl., but not limited to, the interaction with the other issues linked earlier), and ultimately lack of consensus. No amount of code will solve this.[^1]
> 
> [^1]: To Domen: observe how you're either not recognizing this, or pretending to not recognize. Why would that be? Is your goal to incorporate the solution to the technical problem? Is it possible you're really trying to achieve something else?
> 
> Churning through a staging-like jobset for such a patch had been tempting, especially in the cross setting, but it would have to be a separate jobset, and it's not going to be "applied by default". If one wanted to run these tests on the nixos-org infra, they'd have to go and talk to the staging people (we should have had 100x the compute by now with all the companies around, but mhmhm)
> 
> We still don't know if we might need to change the format (e.g. to incorporate priorities) or the location of the cache (e.g. to facilitate a later linkage), and we've no provisions for how the linker and the cache from different revisions of the patch are supposed to interact.
> 
> We still cannot trust the `--build-resolution-cache` flag or the latest patchelf releases, but there should be a way to make this merged logic a "no-op in the worst case".
> 
> Regarding the previous exchanges:
> 
> > You have not read carefully the work it seem
> 
> No. I have.
> 
> > if you look at the commit you'll see it's co-authored by pennae
> 
> No. You're attributing to @pennae something they didn't write and putting (many) words into their mouth. You've blurred the line between the prior work and the novel contribution too, cf. the anti-plagiarism guidelines I have linked.
> 
> I am still trying to compile a reviewable diff between your PR and the previous work, but that's on a back burner.
> 
> > Have you read the diff?
> 
> Please read the review and don't rush to respond.
> 
> > FWIW my authorship of https://arxiv.org/abs/2211.05118
> 
> No objections to shrinkwrap, to "breaking apart the shared object", nor to "mapping out &c". Reflected in the edit. The criticism is specifically concerning https://discourse.nixos.org/t/attention-nix-and-tacos-is-all-you-need.
> 
> Addressing both of you: that the presentation in this PR, in the devenv blog, and in the PDF is misleading and exaggerates the extent of the authorship is evident from comments such as Dawn's: https://discourse.nixos.org/t/making-devenv-start-fast-and-the-whole-nixpkgs-with-it/78594/3. The several spam messages that appeared here earlier suggest likewise.

I'm very sorry I've done week worth of improvements that made you feel this way.
