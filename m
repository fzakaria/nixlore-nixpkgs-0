From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkDerivation: delay stdenv.cc checks
Date: Thu, 28 Aug 2025 10:39:56 +0000
Message-ID: <437867.r3164288523@nixpkgs.nixlore.dev>
In-Reply-To: <437867@nixpkgs.nixlore.dev>
References: <437867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437867#pullrequestreview-3164288523
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`stdenv` evals and can be used to build `hello`, the problem motivating this PR seems solved. The fix is better than my proposal in https://github.com/NixOS/nixpkgs/pull/432924#issuecomment-3232559996 too.

This has my approval for "seems to work", i don't know enough about stdenv/mkDerivation things to properly judge the changes for potential side effects (setting `HAVE_LLVM`/`HAVE_GCC` to empty strings, for example - though that could be fixed by the old ugly `(if ... then "HAVE_LLVM" else null) = `).

Thank you for taking a look at this!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
