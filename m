From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 16:07:51 +0000
Message-ID: <545925.c5084280708@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5084280708
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t0yv0 Can you check if this PR also works if you replace `NTL_THREADS=off` by `NTL_TLS_HACK=off`? You don't need to push a commit, testing locally is fine. If this works, I think we could actually disable this hack for all Darwin NTL builds, and perhaps even for all platforms. The point is that I don't think this is Sage-specific, and it could affect everything that uses NTL; it's just that Sage is the only "big project" (in the sense of having other TLS-using dependencies) to currently do so.

Reason: The TLS hack was introduced in NTL 9.8.0 (see the [release notes](https://libntl.org/doc/tour-changes.html)) due to a lack of proper `thread_local` support in compilers. In general, many projects hacked around `thread_local` support bugs by using GCC's special `__thread` support or pthreads's TLS implementation, but that caused linking issues for Darwin. Nowadays it seems like compilers implement `thread_local` in a more standards-compliant manner, and there are reports it doesn't suffer from the linking issues you encountered. See, e.g., https://github.com/grpc/grpc/pull/24247 for related discussion.
