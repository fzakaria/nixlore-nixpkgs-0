From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Thu, 20 Nov 2025 15:39:09 +0000
Message-ID: <439074.c3558721147@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3558721147
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis sorry for late reply

> > @adisbladis Before reverting what was brewing and collecting feedback for a long time, could you please provide more specific suggestions here?
> > > It has no internal usage & is pure overhead at the moment
> > 
> > 
> > It has external uses and was really expected even in 25.05. See #354012 for more context (also cc @nikstur here).
> > > The design looks overly memory intensive (way too many attrsets all over the place)
> > 
> > 
> > Could you please be more specific here? While the final implementation of this PR increases the total amount of attrsets needed for evaluation, [several](https://github.com/NixOS/nixpkgs/pull/430132) [spinoff](https://github.com/NixOS/nixpkgs/pull/430969) [PRs](https://github.com/NixOS/nixpkgs/pull/431756) reduced all these numbers significantly, which more than pays for this. Of course, it would be nice to keep optimising our eval times, but I think we should do this gradually, without reverting any new feature that needs more resources. You can't expect every PR to be perfectly optimised and not require any additional resources before it lands. This is just not how the world works.
> 
> You can't just say that something unrelated makes up for adding evaluation overhead. That's not how this works _at all_. Using that logic I could go and introduce all sorts of performance regressions all over the place. Sounds great, eh?

I'm sorry, I didn't convey the meaning correctly. We had that unoptimised code for quite some time, and nobody seemed to complain about it. Working on this PR, I found those optimisation opportunities and fixed them. I only landed them separately to have a clear picture of the performance impact of all the code related to CPEs. Overall work on CPEs made Nixpkgs evaluation faster. It doesn't mean that we can ignore potential issues in it, but it does mean that it is within the bounds of the performance that was, and still is tolerated.

In general, I find that trying to make things perfect before merging them can only lead to PRs being stuck in review purgatory, and features getting abandoned. I'm not saying that we should land completely unoptimised and hurtful code, especially in critical evaluation paths. I'm saying that we should land "good enough" code and optimise it while allowing users to start using new features, making Nixpkgs better for everybody.

> > @adisbladis @K900 We need this feature to land in the release to start collecting data for vulnerability tracking initiatives. I find it very frustrating that you've decided that this needs to be reverted 2 months after it was merged with no proper review (apart from how "it looks") and with no time to address any feedback you might provide before the release.
> 
> I find your sense of urgency disturbing.. This is at the very core of nixpkgs and will seep in into the evaluation of every single derivation created. Additionally this touches on API stability: The confidence of `meta` fields to be correct needs to be very high because we can't just go and break the API after the fact.

The design of this feature includes versioning. This allows us to break API in the future in a safe manner, so if we find that the current API is too heavy, we can address that in the future.
As for urgency, this PR (well, the [original one](https://github.com/NixOS/nixpkgs/pull/409797)) was on review for about 3 months, following 6 months of discussions in the original [issue](https://github.com/NixOS/nixpkgs/issues/354012). I don't believe this shows careless urgency, the feature is ready to be used, the design was mostly settled. I tried to implement it to the best of my ability, and several people reviewed it.
What makes you not so confident in this process?

-----

> I think the entire design looks problematic. But I'll mention a few specific instances of why this should be reverted.
> 
> ```nix
> */
> tryCPEPatchVersionInUpdateWithVendor =
>   vendor: version:
>   let
>     regex = "([0-9]+\\.[0-9]+)\\.([0-9]+)";
>     # we have to call toString here in case version is an attrset with __toString attribute
>     versionMatch = builtins.match regex (toString version);
>   in
>   if versionMatch == null then
>     {
>       success = false;
>       error = "version ${version} doesn't match regex `${regex}`";
>     }
>   else
>     {
>       success = true;
>       value = {
>         inherit vendor;
>         version = elemAt versionMatch 0;
>         update = elemAt versionMatch 1;
>       };
>     };
> ```
> 
> This is going to cause a lot of intermediate attribute sets to be allocated and is going to be another instance of #269637.

This code is only used when `product` field is set, but others aren't. I expect this to be a rare occurrence. It also doesn't affect `meta` API, so we can change it to a less abstract version later if needed.

> ```nix
> defaultCPEParts = {
>   part = "a";
>   #vendor = null;
>   ${if attrs ? pname then "product" else null} = attrs.pname;
>   #version = null;
>   #update = null;
>   edition = "*";
>   sw_edition = "*";
>   target_sw = "*";
>   target_hw = "*";
>   language = "*";
>   other = "*";
> };
> ```
> 
> needs to be moved up in scope to not re-allocate for the same attrset on every invocation.

Note that this attrset depends on `attrs`, so it cannot be just moved up. We could move up the part that doesn't depend on `attrs` and only create a new attrset if `pname` is set (we'll have to ultimately create 2 attrsets to do so). I think this would produce more attrsets, because `pname` is set in majority of cases.

> These design issues don't surface in benchmarks yet because this feature is barely used.

Please note that these are not design issues, but rather potential performance pitfalls. We can address these if they actually become problematic, after we can measure the actual usage and actual impact. Otherwise any of these optimisations can turn out bad for the common usecase in the long run. Remember that premature unmeasured optimisation can always become its own enemy.

-----

I'd like to reiterate that when performance of some piece of code is bad, I find it better to fix performance issues rather than reverting features. Please let me know if you find any other issues with this code. If there is a way to optimise them, we can discuss it and implement it.
