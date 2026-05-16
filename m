From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Sat, 16 May 2026 22:31:27 +0000
Message-ID: <518204.c4468416193@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4468416193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to put an end to this discussion here:
- Dynamic architecture dispatch based on if AVX2/AVX512 is available is awesome! and allows us to improve performance for people with newer CPUs sometimes dramatically. If we do that for an extra 15 MB than it is basically free.
- For perspective I use ollama with CUDA where the cuda .so file is 729 MiB.
- Upstream is free to do what they like in their nix files and we can use them for reference but if we have a good reason to do something different than we are free to do so.
- I think the comment is long, but the hint with the placement is important and than the explanation is a good length and it adds valuable information.

---

> People can just read this PR if they really care...

We want to make it easy for future contributors to find the information they require to make adequate decisions. Doing it like nh2 did is industry standard and best practice.

> If you want to have these flags enabled then you should follow what conditions they used upstream and allow users to overwrite them with attrs. These flags should probably also be near the end where the reset of them are.

The Dockerfiles turn them both of them on per default with no conditions, so I think we can follow that
https://github.com/search?q=repo%3Aggml-org%2Fllama.cpp+GGML_CPU_ALL_VARIANTS+language%3ADockerfile&type=code&l=Dockerfile

> 142: useless comment, literally just what the var is called

The variable does not contain anything about march and it was there before. What does ggml native mean in that context? It could be a way to execute the format differently.

> 148-149 pinning this to a specific commit is a poor idea, if any updates happen to this then behavior changes then people are still reading (again completely misleading comment block) which will likely make things worse as the only time people read comments are when things go wrong really.

I know what you are referring to but if we do not add the commit in the URL than changes to the files can point to some completely unrelated line and it would be very hard to know where the URL originally pointed to.

> If I see .so files in bin/, I immediately assume a packaging mistake. Reviewing for these is exactly our task as maintainers/committers.

100% agree with that.

> We need to review hundreds of PRs per year,

Make that a week 😂 

> We need to review hundreds of PRs per year, and do not always have time to deep-dive into every upstream project's code to figure out why a flag is right for nixpkgs. If it's not obvious, and the derivation writer knows it, they better write it down to save time for the commiter and any nixpkgs user that reads the code afterwards.

Yep 👍🏼
