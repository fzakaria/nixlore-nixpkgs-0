From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Sat, 16 May 2026 17:59:11 +0000
Message-ID: <518204.c4467686743@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4467686743
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuannan Sorry that took a while!

> The actual functionality of these flags are best described by the upstream as they ultimately control what they do, there is no point for us to reflect these comments in our package

My goal is not to describe what the flags do, but why it's the right thing for nixpkgs to use these flags.

As a committer one has to be able to look at a derivation, and should not wonder "why is this there?".

> * 143-144: just flat out inaccurate and misleading.

What is inaccurate and misleading about it?

```
   # This avoids illegal instructions on older CPUs and gives optimal performance 
   # on newer ones without needing separate builds. 
```

You do get illegal instructions on older CPUs if you just build with e.g. `-DGGML_AVX512=ON`. `-DGGML_CPU_ALL_VARIANTS=ON` is the only way I'm aware of to make a build that has good performance, and will not crash on older CPUs.

I believe it makes sense to comment that because none of that is obvoius. `-DGGML_CPU_ALL_VARIANTS` is not a standard flag across CMake projects, but something specific to `llama-cpp`. As committers when doing reviews of 100s of nix packages, we do not always have time to dive into each project's build system just to figure out if a given flag makes sense or not.

> * 145: also extremely misleading and wrong, "13x" is just random number that is specific to you at the very best, even then it's still very misleading as it's workload, machine, update, and even weather specific!

I'm stating a number so that I don't have to write "it's faster, trust me", without quantifying what "faster" means. If the speedup was 3%, it might not be worth using these flags.

The full benchmark details are in the commit message. The point of the comment is to make clear to other nixpkgs contributors what the reason is this flag is used.

> * 146-147: no one cares why it's in this

Definitely people care.

If I see `.so` files in `bin/`, I immediately assume a packaging mistake. Reviewing for these is exactly our task as maintainers/committers.

If we don't comment that here, a fellow nixpkgs contributor might notice it, assume it's wrong, go to this file, work on a fix, PR it, only for us to tell them here in the review that it was intended all along. That wastes their and our time. If we have figured it already, why not make it clear?

> * 148-149 pinning this to a specific commit is a poor idea, if any updates happen to this then behavior changes then people are still reading (again completely misleading comment block) which will likely make things worse as the only time people read comments are when things go wrong really.

All Github links should be pinned, otherwise they might no longer work tomorrow, or point at something completely different (extra confusing).

It also makes clear which version the writer was looking at, to immediately know whether the referred information is outdated or not.

> * 151-152: should be at the bottom where the actual arches are declared, they are closer in relation to the architecture types than an important header var.

Done, my last push moved it down.

I had originally put it next to `GGML_NATIVE` because the flags are most closely related to that. But I have no opinions on where in the flag list they should be, happy to move them where you consider them best.

> This bit is at the top as Nix builds for all the arches at the all he time so the cache is able to serve all users with the same package.

I do not understand this point. What does the position in the list hav eto do with the cache?
If the presence of flags is changed (e.g. with the `cpuArchDynamicDispatch` arg I added), the derivation will have to be rebuilt, no matter the order of flags in the `cmakeFlags` list.

> Look man, I don't want to be a massive debbie downer, I really appreciate that people are contribution to this repo

I think we both are looking to make things maximally maintainable, which is good!

My perspective comes from the common workflow nixpkgs commiters have:

We need to review hundreds of PRs per year, and do not always have time to deep-dive into every upstream project's code to figure out why a flag is right for nixpkgs. If it's not obvious, and the derivation writer knows it, they better write it down to save time for the commiter and any nixpkgs user that reads the code afterwards.

Having read now the issues that you linked I understand your perspective a bit better now. You were hoping to have the same `.nix` file in nixpkgs and `llama.cpp`'s repo; in the latter (and to the developers of the latter), my comments may be much more obvious that to nixpkgs contributors. But I think that is difficult, see next comment.
