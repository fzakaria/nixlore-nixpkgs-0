From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2026.07.04 -> 2026.08.19
Date: Thu, 20 Aug 2026 15:56:28 +0000
Message-ID: <554611.c5358407657@nixpkgs.nixlore.dev>
In-Reply-To: <554611@nixpkgs.nixlore.dev>
References: <554611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554611#issuecomment-5358407657
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What Sandro said is all correct. To corroborate his words and to understand things better, I gathered the information below.

---

According to the documentation [^1]:

> As a rule of thumb, if the number of rebuilds is **500 or more**, consider targeting the `staging` branch instead of `master`; if the number is **1000 or more**, the pull request causes a mass rebuild, and should target the `staging` branch.

So it seems that for rebuilds under 1000, targeting `staging` is suggested, but `master` is still safe. I guess it depends on what' being rebuilt and how heavy it is on Hydra. Also, the Nixpkgs CI sets 1000 rebuilds as a hard limit and would leave a comment in the PR if this is not respected [^2].

This said, as Sandro mentioned, the docs [^3] also say:

> Changes causing a rebuild of all NixOS tests get a special [`10.rebuild-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests) label.
> These changes pose a significant impact on the build infrastructure.
> 
> Hence, these PRs should either target a `staging`-branch or `staging-nixos`-branch, provided one of following conditions applies:
> 
> * The label `10.rebuild-nixos-tests` is set, or
> * The PR is a change affecting the Linux kernel.

But it seems there are exceptions even to this [^4].

So in conclusion, CI is your friend and will guide you in choosing the correct branch ;)
But you should still check the previously merged PRs as well, just in case.

[^1]: https://github.com/NixOS/nixpkgs/blob/6aa8087120f69f26c9d39940c7fd8771646d9ac5/CONTRIBUTING.md#changes-causing-mass-rebuilds
[^2]: https://github.com/NixOS/nixpkgs/blob/676bb8b57661ab9b36ca576e0910eff919a6a180/ci/github-script/check-target-branch.ts#L145-L156
[^3]: https://github.com/NixOS/nixpkgs/blob/6aa8087120f69f26c9d39940c7fd8771646d9ac5/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests
[^4]: https://github.com/NixOS/nixpkgs/blob/a9a20d647dfda8f183ad5486fe8d421b1cd260cd/ci/github-script/check-target-branch.ts#L115-L133
