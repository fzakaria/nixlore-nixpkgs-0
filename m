From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Wed, 13 May 2026 13:13:39 +0000
Message-ID: <518204.c4441358118@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4441358118
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't see a point of these comments at all. If anyone cares about what the flags do they can just read the upstream source for them. Your comments are inaccurate at best as they don't fully encapsulate what it does and why they are there.

The actual functionality of these flags are best described by the upstream as they ultimately control what they do, there is no point for us to reflect these comments in our package if no one can even override them. This is just extra maintenance i.e. liability for us.

Lines:
- 142: useless comment, literally just what the var is called
- 143-144: just flat out inaccurate and misleading.
- 145: also extremely misleading and wrong, "13x" is just random number that is specific to you at the very best, even then it's still very misleading as it's workload, machine, update, and even weather specific!
- 146-147: no one cares why it's in this, if the upstream decides to do this it's none of our business. I believe you might even be able to override this location with a build flag, but I've not fully explored the cmakefile to see where `CACHE PATH` propagates to.
- 148-149 pinning this to a specific commit is a poor idea, if any updates happen to this then behavior changes then people are still reading (again completely misleading comment block) which will likely make things worse as the only time people read comments are when things go wrong really.
- 151-152: should be at the bottom where the actual arches are declared, they are closer in relation to the architecture types than an important header var. This bit is at the top as Nix builds for all the arches at the all he time so the cache is able to serve all users with the same package.

Look man, I don't want to be a massive debbie downer, I really appreciate that people are contribution to this repo, in fact I've started looking into issues exactly like this if you've got any ideas on how to rectify them:
https://github.com/NixOS/nixpkgs/issues/518404
https://github.com/ggml-org/llama.cpp/issues/22872

If I were you, what I would do is just remove all your comments as are not useful, infact they are misleading, and precompute the vars for these via an **INCLUSIVE** check to be inline with upstream, i.e. if the upstream .devops files for our supported varients have them, then enable them with the option to override them. The reason I say this is because of this PR: https://github.com/NixOS/nixpkgs/pull/515886 and hopefully more to come in the future such as maybe CANN where these flags are not enabled by default.
