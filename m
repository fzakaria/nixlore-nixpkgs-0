From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 21:48:17 +0000
Message-ID: <470035.c3746718991@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-3746718991
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm gonna have to start a fresh build to tell you what tests exactly fail, but it was mostly (if not entirely) tests in Clang.
All the LLVM tests passed. It's just because of the weird trick with the `ccWrapperStub` that the tests get a clang that behaves slightly differently than they'd expect (and there're many tests that care about those edge cases).

I tried a bunch of different ways to get `lit` to use the unwrapped clang, but couldn't ever get it to work properly.
The simplest way around that would probably be to not build `libdevice` alongside the rest, but I'm not sure it supports standalone builds (as most other Intel-authored LLVM packages don't either)

Also I'm gonna squash everything once the review is done, just keeping it for now to avoid the force-push mess
