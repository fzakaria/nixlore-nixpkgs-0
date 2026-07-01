From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Wed, 01 Jul 2026 18:43:04 +0000
Message-ID: <536700.c4859023951@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4859023951
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I think the real root problem is expressed here:

> This significantly increases build time for users who simply want to install and use sagemath (several minutes to 30+).

It is not expected for users to build sage-tests locally! Under normal circumstances, sage-tests successfully builds in Hydra, and this gets cached, as with all other packages. Ideally, when sage-tests fail on Hydra, they will do so because of a package version mismatch, and the tests will also fail locally. So there are two problems:

1. When there's a mismatch between versions (or any other real test failure), users shouldn't need to build sage-tests; Nix should just tell them Sage is broken. This is what https://github.com/NixOS/nixpkgs/issues/55648 is all about, and I agree with that.
2. Sage tests should be robust: If they fail on Hydra, that should be because of a real problem and not just a flaky test. I also agree with this, but the way to fix this problem is to report flaky tests! I filed https://github.com/NixOS/nixpkgs/pull/537530 to mitigate a particularly annoying intermittent test failure, hopefully this will address the immediate concern.
