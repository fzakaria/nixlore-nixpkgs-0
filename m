From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 19 Aug 2025 13:41:34 +0000
Message-ID: <430490.rc2285316847@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2285316847
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,182 @@
> [...]
> +        Restart = "always";
> +      };
> +    };
> +
> +  }
> +  // lib.optionalAttrs (options ? finit) {
> +
> +    finit.service = {

The modularity aspect is mostly about the ability to import any piece of service logic into any service name, and the ability to group such services together into a single service with "sub-services".

@ElvishJerricco @K900 what you describe is portability, which is separate from the modularity aspect. Portability is underdeveloped, that is very true. This system should grow more _inherently portable_ options, of which currently the only examples are `process.argv` and the sub-services option.

Then why did we merge an unfinished abstraction?
- The modularity part is finished and provides value independently of any attempt at portability.
- The module system can deal with leaky abstractions. For instance, I can enable postgres and meddle with its systemd units in the same configuration. That's not to say it doesn't come at a cost, but some escape hatches are ok.
- It gets the ball rolling on the portability aspect.
- By having real services before we add more abstractions (inherently portable options), we are more likely to find the right abstractions without over-engineering them or getting stuck in analysis paralysis.

I believe portability is worth pursuing, but some things need to happen:
- Portability must not burden NixOS maintainers who have no interest in it. We've covered this somewhat in https://github.com/NixOS/nixpkgs/pull/431396 (only merged just now), but testing is still a problem.
  We've had an undocumented rule saying Nixpkgs must not import expressions from elsewhere, for security, performance and monorepo simplicity reasons. `nixpkgs/ci/pinned.json` violates the most basic phrasing of the rule. Instead, production use of Nixpkgs must not import anything. We can still meet that requirement as long as any imported configuration managers are only used for tests; specifically `passthru`-style tests which aren't built by Hydra.
- Improve our documentation / communication. I think #431396 may help, but probably needs more work.
- Add more of these "inherently portable" options. For this, having all expressions in (mostly) one repo is a real benefit. Only if we have those tests though!

I can help with documentation and reviews.

Whether portability in nixpkgs modular services becomes a success depends entirely on participation from those who want it.

I see two possible outcomes:
A. The "things that need to happen" are done and service modules in Nixpkgs are increasingly portable.
B. Those things aren't done, and portability of service modules is scrapped from Nixpkgs. Out-of-tree service modules can still choose to add their own portability, and they're only slightly worse off by the Nixpkgs decision.

(A) would be great, and (B) is also acceptable.
I would like us to provide an opportunity for (A), but if the current development approach is not deemed acceptable, we could go for (B) first and consider re-adding in-nixpkgs portability if and when all of the things to be done are covered.
