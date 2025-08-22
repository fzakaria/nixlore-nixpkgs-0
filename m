From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 08:38:39 +0000
Message-ID: <435345.c3213565228@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3213565228
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Honestly not happy with adding all of this just for bootstrap on linux ...
> >
> > ... we now just have a single generic.nix base file instead of every release having its own copy of the same file.
>
> disagree

This PR is an _overall_ reduction in nix code.
Having a common generic builder with versioned changes does have the benefit of not being freshly created and duplicated every update. Also to find when skopeo was added as a smoke test I had to go back pretty far across multiple files but with the generic common builder that's trivial.

---

> Also prefer not needing gccgo.

Reasons would help to make an informed decision.
Having a 1.4 intermediate can avoid the need, but it does mean a longer bootstrap chain if we never cut it short for `gccgo` and keep with the $M = 2 \left\lfloor \frac{N - 2}{2} \right\rfloor$ bootstrap going forwards.
I don't currently have a strong opinion either way and `gccgo` only skips 1 step of the chain currently, but it'd be useful to know for the future where we may be faced with 3 or 4 steps we could jump over just using latest `gccgo`.

---

With cross issues this PR does require some more work, but from-source bootstrapped builds are valued by a lot of people. The go project itself can benefit from their bootstrapping journey claims being actualized and tested.

It'd also be worth getting input from multiple members of the nixos golang team.

For hash generation we could still generate all platform hashes for binary releases and provide an arg for setting `bootstrap` in `go/1.24.nix` etc so people can still easily force binary bootstrapped builds.
We can also still build binary bootstrapped linux builds as a smoke test so we know we can always switch back if ever necessary.
