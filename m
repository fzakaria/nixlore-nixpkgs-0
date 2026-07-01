From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redis: flaky tests?
Date: Wed, 01 Jul 2026 09:41:45 +0000
Message-ID: <537321.c4852883528@nixpkgs.nixlore.dev>
In-Reply-To: <537321@nixpkgs.nixlore.dev>
References: <537321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537321#issuecomment-4852883528
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When rebuilding redis locally, it kept failing various tests. After a bunch of retries it finally built.

I had similar issues in the past. It was mostly memory tests that sometimes kept failing and needed 2-3 tries to succeed. Since hydra always built the package fine I didn't bother. 

> It might be worse on a machine that's not super powerful? Would there be an easy way to do per-test retries? Or move some of the heavier tests to `passthru`?

The redis test suite is very heavy compared to the normal build. Redis without tests takes me around 30 seconds to build. With tests up to 20 minutes. Some packages set `doCheck` to false for the standard package and enable tests in a overwritten package in passthrough.
