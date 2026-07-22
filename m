From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ci/pinned: bump nixpkgs
Date: Wed, 22 Jul 2026 13:41:19 +0000
Message-ID: <544555.c5046633174@nixpkgs.nixlore.dev>
In-Reply-To: <544555@nixpkgs.nixlore.dev>
References: <544555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544555#issuecomment-5046633174
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>        … while checking the derivation 'devShells.x86_64-darwin.default'
>        error: Nixpkgs 26.11 has dropped support for x86_64-darwin.

This is the first ci/pinned bump that targets a Nixpkgs revision where x86_64-darwin is fully deprecated. Since we still test that platform on 26.05, and use some pinned packages to do so, we run into problems.

IIUC, suppressing the error would not be enough as hydra is no longer building/caching Nixpkgs for x86_64-darwin.

I wonder, do we temporarily need to introduce a `stable-nixpkgs` input to ci/pinned for x86_64-darwin tests?

Or maybe some of these tests could build the local packages instead of the pinned packages (may be problematic for staging branches)?


EDIT: https://github.com/NixOS/nixpkgs/pull/545390
