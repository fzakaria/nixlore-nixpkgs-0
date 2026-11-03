From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [RFC] darwin.mkAppleDerivation: reduce closure size, meson: add mesonMinimal, python3: add withZlib flag
Date: Tue, 03 Nov 2026 18:01:22 +0000
Message-ID: <582736.c6611606022@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736#issuecomment-6611606022
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin intentionally does not use python3Minimal in the stdenv bootstrap. It builds Python once and reuses it for everything that needs Python (e.g., LLVM’s test suite and Meson). If we can reduce the number of dependencies that Python takes, I’d prefer to do that rather than to introduce another build of Python into the bootstrap.

Yeah, I realized shortly after posting that asserting this reduces stdenv rebuilds was a bit premature and the situation is a bit more complicated than I assumed at first.
The main idea in this PR (as well as then related PRs) is allowing to build meson (and ninja) with just python3Minimal, and I think that's quite beneficial in itself.
I've continued tinkering a bit with the darwin stdenv a bit and might be able to offer some futher improvements, but I'll probably move that to another PR to keep the scope of this PR manageable. I'll probably also remove the darwin.mkAppleDerivation changes for now.
