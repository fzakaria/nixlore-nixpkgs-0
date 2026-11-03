From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 07:35:06 +0000
Message-ID: <581583.c6598037859@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6598037859
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm genuinely curious how you determined this. Were they continuously failing to build, or failing repeatedly as a function of other dependencies breaking? How did you collect that signal?

To clarify, these were failing on their own, not due to failed dependencies. I queried Hydra for the last successful build and went through the entire build history for each one.

Right now, there are 2,147 darwin packages that have never built successfully on Hydra (only 250 of those are actually marked as broken), and only 184 packages with a last known successful build are currently marked as broken.

I did this manually at first when I started marking them, but I've since created a digest so I can easily check the overall numbers or pull data for a single package. That information is available in a service I built for maintainers that I'm currently testing.

> 
> Repeated breakage is rather common across Nixpkgs, and is why we conduct survelliance. It's not an indication that a package is broken, just that packages struggle with our continuous updates.

Those were not included.
> 
> You know why I'm upset with you? 1) Marking hundreds of packages as broken takes them and their dependents away from users (and Darwin is an embattled platform). 2) finding and fixing the incorrectly marked packages creates an extra workload on a small subteam. Ultimately, it's our (the darwin team)'s role to manage our platform.

I'm honestly not sure why you are upset with me, especially since I've always dedicated so much time to fixing darwin builds and adding macOS support for packages. I wasn't officially on the darwin maintainers team until recently, but I was actively working on darwin packages long before that.

Here are a few examples of where I added support:

- https://github.com/NixOS/nixpkgs/pull/565662
- https://github.com/NixOS/nixpkgs/pull/567455
- https://github.com/NixOS/nixpkgs/pull/566828
- https://github.com/NixOS/nixpkgs/pull/565409
- https://github.com/NixOS/nixpkgs/pull/445197

Right now I'm also working on adding support to retroarch, which is unavailable on darwin since 2022.

This tracking issue is another example:

- https://github.com/NixOS/nixpkgs/issues/563742

Look at the completed ones, you will see I fixed most of them individually myself instead of just marking broken in bulk, and I was the one that started the tracking issue.

Some examples:

- https://github.com/NixOS/nixpkgs/pull/563851
- https://github.com/NixOS/nixpkgs/pull/564550
- https://github.com/NixOS/nixpkgs/pull/565338
- https://github.com/NixOS/nixpkgs/pull/566939

The packages I marked as broken hadn't built successfully in years, so I'm honestly not sure how I removed them from users or created extra workload.

The committer who merged those PRs also checked their dependents and Hydra histories. The few exceptions we encountered only seemed to work because Hydra had a stale binary cache of a dependency. Whenever we tried building them locally without the cache, they always failed.

@pbsds, I'd really appreciate your perspective on this, since you merged most of those PRs and definitely know more about the subject than I do.

I genuinely want to know if I acted without understanding the bigger picture here, as Sara suggested. I did all of this in good faith, but based on Sara's feedback, it sounds like I'm just creating more work for others and that my efforts might not be welcome in Nixpkgs.

Going through some of the ones I marked as broken and were since then fixed, I see they did require substantial changes, not just reverting the "broken":

- https://github.com/NixOS/nixpkgs/pull/572826
- https://github.com/NixOS/nixpkgs/pull/573285
- https://github.com/NixOS/nixpkgs/pull/523269
- https://github.com/NixOS/nixpkgs/pull/520703
- https://github.com/NixOS/nixpkgs/pull/510688

Here are the treewides:
https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+state%3Aclosed+treewide%3A+mark+as+broken+on+darwin+last+successful+Hydra+build+author%3Aiedame
