From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Thu, 05 Mar 2026 18:06:02 +0000
Message-ID: <494349.c4006764624@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4006764624
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support this endeavor. I have a few thoughts, sitting here in the PlanetNix hall.

The focus is on review, rather than on merge. With security-sensitive package PRs, having timely merge with appropriate review is critical. Is the intention that a ✅ from `@NixOS/security-review` will get merged by the reviewer quickly?

Another curiosity in my mind has to do with NixOS modules. As noted in the details for how these packages were determined, the NixOS system is the root of why these packages. For me, reviewing and merging NixOS modules are the most scary from a security and regression point of view, because it's very hard to get a sense of whether the change is correct in the totality of NixOS evaluation. Packages are easier, from the *Nixpkgs* POV, because there's a straightforward way to validate and understand what good looks like. **Do you have thoughts about how to do security review on core NixOS modules?**

On the selection process of which packages and services, I suspect that the list will change based on [new techniques](https://github.com/NixOS/nix/pull/15183) like the new command in Nix 2.34 where `libexec/nix-nswrapper` is used to run the Nix daemon in an unprivileged user namespace on Linux. Personally, I'm incredibly excited for this: shrinking the list of complex-but-rootful services is the right direction.

Finally, as a practical matter, I use an LLM to help understand the upstream changes for security-relevant software. I recommend this practice. Reading through hundreds to thousands of commits is not easy for a human to do, but often is trivial for an LLM, and its ability to point out what's likely to break for upstream users -- when dependencies are added or removed -- is extremely useful. This isn't reneging on the review process; it's stepping up to review upstream changes in a way that I desired to do but just couldn't spare the time to do.
