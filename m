From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Sat, 11 Oct 2025 20:24:05 +0000
Message-ID: <450570.c3393638056@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3393638056
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hope you don’t mind me answering anyway :)

The cost of any given old package is not high by itself, in the absence of security issues. However, habitually keeping old versions of software around has a high maintenance cost: old software will often break when used with new compilers and libraries, which necessitates either manual backporting work or keeping around old versions of those dependencies – which then repeats in turn, until there is an entire load‐bearing shadow dependency tree of old versions. And *then* one of those old versions doesn’t work with a new Linux kernel version, macOS release, or CPU architecture… or has a serious security vulnerability… and the real pain begins.

On top of that, any other necessary fixes or behavioural changes will often have to be repeated across multiple versions, if they are widely used. It’s also very common for unnecessary pins of old versions to be introduced and then not resolved even after upstream fixes (automated ratchet checks would help here, but I’ve found it’s essentially impossible to prevent with manual review). That means that packaging multiple versions by default would cause exponential maintenance burden; indeed, whenever some `staging` work causes a regression in old versions of a multi‐version package, I do my best to try and eliminate it by bumping old users rather than patching around it, because I know it’s only a matter of time until the next problem. (Recent examples from the CMake 4 and LLVM 21 bumps: https://github.com/NixOS/nixpkgs/pull/441569, https://github.com/NixOS/nixpkgs/pull/443319, https://github.com/NixOS/nixpkgs/pull/443325, https://github.com/NixOS/nixpkgs/pull/442554, https://github.com/NixOS/nixpkgs/pull/442977.)

Using packages from an old Nixpkgs release is a much more reliable way to get working versions of old software without exploding the complexity of Nixpkgs maintenance. But of course we don’t have a hard rule against packaging multiple versions, only a guideline recommending against it where avoidable. In the case of significant fallout, especially with packages that make habitual breaking changes, multiple versions can be justifiable.

For things like compilers or widely‐used build systems, projects *do* want to use new features once they’ve hit major distributions (a bit of a catch‐22! – but we certainly experience pain quickly when we fall behind on e.g. Rust versions), and the reverse dependency closure is so large that single‐handedly dealing with – or even just *assessing* – each regression is not feasible. The ideal case would be to have run a full jobset build with nothing else in it and then automatically triage the fallout to package maintainers before merge. That requires Hydra resources, time, and tooling we don’t really have, though – and Haskell maintainers have found that even with tooling like that they end up triaging and fixing more regressions than a small team can really sustainably manage. As I said in my other comment, it’s a shared desire of the Nixpkgs core team to improve the situation here, but we’re not there yet, and can’t really stop updating everything until we get there.

The EOL concern is not a major factor for CMake specifically in my view; CMake is not completely security‐irrelevant (it is a networked interpreter that runs with high privileges on developer machines!), but not the central case of a package where we really want to drop a version as soon as it goes EOL. It is more salient for other packages, although on long enough timescales I would expect to see issues like “the old version of CMake requires insecure versions of OpenSSL and Expat”. (Whether CMake 3 is actually EOL or not, I am not sure. They have a [formal support schedule](https://www.scivision.dev/cmake-eol-schedule/) for policy versions, but seemingly not for the actual codebase that I could find. There seem to have been recent bug fix releases, so I’d err on the side of assuming that CMake 3 will be maintained on a best‐effort bug fix basis for a little while longer.)

CMake is a weird case: they are so dedicated to backwards compatibility that even though the current release supports emulating versions up to a decade old, it was so easy to pin a request for strict compatibility with an old version and forget about it that just those unnecessary pins themselves are causing issues. We are now experiencing precisely the pain we’d have if we packaged separate versions of CMake for an entire decade and then had to drop the oldest ones.

Since CMake 4 provides practical backwards compatibility for old versions, I think the intermediate state would have been not to introduce two separate packages, but to make our CMake hook automatically bump the minimum policy version to 3.5. This would have broken only the very small number of packages that truly require policy versions older than that, without incurring the full costs of a complete up‐front migration. However, it’s a divergence from upstream behaviour that would hide potential issues – and at some point they will phase out earlier policy versions again. So that is not a stable long‐term state.

You’re right that the major decision we could make is when to flip the default and cause these issues that were previously warnings in CMake 3 to become the hard errors – at some point we have to do it, and some fallout is inevitable. The big question is whether we would see significantly less fallout if we waited. CMake 4.0.0 was released in March, before the 25.05 freeze, so we already skipped an entire release cycle and a half.

Would delaying CMake 4 by default to 26.05, over a year after it was released, have caused significantly fewer regressions? I am not sure. Arch and Alpine already offer CMake 4 exclusively and Gentoo also did an update quite early. I understand that most Windows users seem to be getting CMake 4 exclusively too, from seeing PRs and issues around the place while working on the transition. Many of the regressions I saw already had merged upstream commits that had not yet reached a stable release. On the other hand, some of those projects hadn’t cut a stable release in years, so waiting for an update rather than patching would not have been feasible.

In other cases, there was already an upstream release with a fix – but we hadn’t updated to it in Nixpkgs. Sadly, a lot of packages just don’t get updates and other maintenance from their listed maintainers in a timely manner, and it falls on people doing wide‐scale changes to handle them. Those would have regressed no matter what.

Finally, there were a lot of projects that had open upstream fix PRs that weren’t getting reviewed in a timely manner, or whose development was moribund in general. Waiting would be unlikely do much good for those, and it was a substantial number of the regressions I saw.

In general, I would say that the ecosystem has not yet reached steady‐state in terms of upstream fixes, but that it’s much more ready now than when CMake 4.0.0 was released. As we are one of the largest software collections, even if we switch after other major distros, it’s inevitable that there’d be regressions – much of the work to fix software upstream for new versions of dependencies is driven by distribution maintainers, and a downside of packaging so much stuff is that we can’t always piggy‐back on the work of other distributions even when the packages have active upstreams.

I think waiting half a year got us the majority of the total benefit we’d get from other distributions. Since CMake had already been warning that support for these old policy versions had been removed for a while, and since you had to pin a compatibility version that is a decade or more old to run into issues here, I would guess that most of what remains would not move in a timely manner by itself. Thankfully, each individual case is very easy to fix in Nixpkgs – and I believe that we have already had the version bumps accepted upstream in some cases, which at least helps move the whole ecosystem forward and pays off some of the freeloading we’ve done on other distributions’ work :)

As I said in my comment on the tracking issue, I unfortunately missed the `staging-next` rebuild cycle where CMake 4 became the default – otherwise I would have done my best to fix failures that pop up during that that weren’t found by the existing testing, especially in non‐leaf packages that have substantial dependencies. That probably exacerbated the fallout people are seeing, sadly.

Whether it would have been best to delay to 26.05 and possibly deal with the costs of having to package CMake 4 separately for that period, I am not sure; my feeling is that it would not have changed the pain significantly and so it’s best to do it now, but there’s a large element of gut feeling in these judgement calls. I do think that now we’re here, reintroducing CMake 3 wouldn’t ease migration of almost any regression compared to the flag.

From my POV, we’ve already experienced a majority of the resulting pain and delaying what remains further probably isn’t a great trade‐off, especially with Zero Hydra Failures coming up, and since even an immediate change to the default CMake version or the hook would take about month to reach `master` from `staging` at this point – there’s no quick fix at this point. But of course I sympathize with people frustrated that their system update is blocked on a regression, and hope we can achieving the tooling improvements that would make this sort of thing less of a bumpy ride on the unstable channel.

> (This became 10x what I planned to write. Sorry 😄)

(Yeah, me too…)
