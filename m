From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Thu, 15 Jan 2026 23:23:20 +0000
Message-ID: <444257.c3757353755@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3757353755
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. So I think we can agree that the end goal is to support these new top-level attributes:

* `rocq-prover` (a basic Rocq setup that includes `stdlib`)
* `rocq-prover.withPackages (ps: [...])` (a way to set up Rocq environments with packages)
* ...maybe some versioned variants, like `rocq-prover_9_0`, `rocq-prover_9_1,`

 But users of `rocq-prover.withPackages` may still want to use the non-compatible packages which are in `coqPackages` but not `rocqPackages`, right? For that reason it seems that `rocq-prover` can't be defined solely in terms of `rocqPackages`, since `coqPackages` is where the Rocq-only packages are combined with the non-compatible packages.

So it still seems to me that fundamentally we can just alias `rocq-prover = coq_9_0` or whatever. (May need to do a little work to ensure `stdlib` is available. One way might be to make sure `.withPackages` is "re-entrant", so you can alias `rocq-prover = coq_9_0.withPackages (ps: [ps.stdlib])`, and still allow `rocq-prover.withPackages` to work properly.)

Please let me know if I'm missing something here.
