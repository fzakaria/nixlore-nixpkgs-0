From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Fri, 31 Jul 2026 13:31:39 +0000
Message-ID: <478061.c5143415837@nixpkgs.nixlore.dev>
In-Reply-To: <478061@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#issuecomment-5143415837
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and oddly, `Certification_Tests/BUG_397/diode` is failing... in the non-parallel version, but it passes fine in the parallel version. This is the same test I deemed "flaky" on Darwin.

Looking into the test, it appears to be sensitive to being run in parallel:

https://github.com/Xyce/Xyce_Regression/tree/d4685581dcd690f701bc281a82ee76bebe5da91c/Netlists/Certification_Tests/BUG_397

I'll update the derivation to run this test standalone and report back.
