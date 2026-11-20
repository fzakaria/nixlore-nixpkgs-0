From: "galabovaa" <galabovaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] highs: 1.14.0 -> 1.16.0
Date: Fri, 20 Nov 2026 23:55:44 +0000
Message-ID: <588814.c7053614686@nixpkgs.nixlore.dev>
In-Reply-To: <588814@nixpkgs.nixlore.dev>
References: <588814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588814#issuecomment-7053614686
X-GitHub-Login: galabovaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review and the log!

The 6 failures all come from the `or-tools` test `bzl_cc_example_cgc_test_solution`. `python314Packages.ortools` is the same derivation, and the other 4 packages depend on it. I think the test is flaky and not related to HiGHS:

- It runs the C++ guillotine-cutting example, which uses only or-tools' own constraint solver. It doesn't call HiGHS.

- Each of its 6 instances has a 1-second wall-clock limit (`--time_limit_in_ms=1000`) and only checks that the solver found some solution with value > 0. On a busy machine, the solver can run out of time first.

- The same C++ passed as `python313Packages.ortools` in your review. Locally, `or-tools` from this branch (linked against `highs-1.16.0`) passed all 611 tests, including this one.

- ortools have already merged the highs 1.16 update in their repo
