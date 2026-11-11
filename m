From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 10:11:38 +0000
Message-ID: <583926.r5857067615@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#pullrequestreview-5857067615
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not as a maintainer, but I confirmed the report, and the new test fails on master and passes with this PR.

IMO the flags should go somewhere else, though. `-isystem` in cc-cflags also reaches pure C compiles, and it comes before the `-isystem` flags from buildInputs, so all of dev/include (llvm/, clang/, ...) is searched first. The suggestion below moves them to libcxx-cxxflags with `-cxx-isystem`, so they apply only to C++ (SYCL) and come after buildInputs, like the C++ stdlib. `include` instead of `echo` also adds the `-fmacro-prefix-map` the stdlib paths get.

`include/sycl/stl_wrappers` is missing too, for the same reason. They `#include_next` the real `<cmath>` and others, so they would go before libstdc++. I have not seen anything break without them. @kilyanni do you know of a case that needs them? If so, I can do a follow-up.

cc @kilyanni
