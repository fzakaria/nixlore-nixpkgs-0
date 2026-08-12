From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Wed, 12 Aug 2026 23:34:35 +0000
Message-ID: <523712.c5274040925@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-5274040925
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> even though [#533376](https://github.com/NixOS/nixpkgs/pull/533376) was merged, CI is still failing for [#523738](https://github.com/NixOS/nixpkgs/pull/523738)

That looks like an intended failure:

> … while evaluating derivation 'nc-indicators-0.3'
>
> error: evaluation aborted with the following error message: 'gtk2 is disallowed from being used within Nixpkgs, because it has certain meta.problems whose kinds are disallowed:

This happens when another package depends on the package you're removing. The intended workflow is to go through the stack trace to find which package is using your problematic-package, and _also_ mark that package as `meta.problems.removal`.

TL;DR: packages with problems can only be used by packages that also have problems. Non-problem packages cannot use problem-packages.
