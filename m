From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.32 -> 0.3.33
Date: Fri, 15 May 2026 09:32:10 +0000
Message-ID: <513589.c4458649488@nixpkgs.nixlore.dev>
In-Reply-To: <513589@nixpkgs.nixlore.dev>
References: <513589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513589#issuecomment-4458649488
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the build failure for Sage on aarch64-linux, with the same test failing. That said, it seems just to be a precision issue and is much less serious than the regressions seen in previous OpenBLAS bumps.

Otherwise, on x86_64-linux, `openblas.passthru.tests` remain fine. On aarch64-linux, `openblas.passthru.tests` except `qrupdate` (known issue) succeed, and `macaulay2.passthru.tests` also succeed with the PR patching the bad test.
