From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] haskellPackages: disable tests on platforms where inspection-testing is unsupported
Date: Sun, 08 Nov 2026 20:08:41 +0000
Message-ID: <582880.c6726482018@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880#issuecomment-6726482018
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going to make use of this extensively, I think we should:
> 
> * override `inspection-testing`'s supported platforms instead of marking it broken for all others
> * use `lib.meta.availableOn` instead of checking the broken flag manually

We probably need to check the whole premise of why `inspection-testing` is marked as broken first, I just assumed that it is marked as broken for a good reason. At first glance it seems like only one of the test suites fails on unsupported platforms, so we might get away with a lot simpler patch instead. I will try to get access to such platform to verify my findings, and rework this PR accordingly.
