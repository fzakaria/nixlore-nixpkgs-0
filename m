From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pybind11: 2.13.6 -> 3.0.1
Date: Sat, 04 Oct 2025 15:01:56 +0000
Message-ID: <448553.c3368321698@nixpkgs.nixlore.dev>
In-Reply-To: <448553@nixpkgs.nixlore.dev>
References: <448553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448553#issuecomment-3368321698
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuriaisaka @dotlambda I have a problem here, because newer version of pybind11 needs scikit-build-core for the build-system, but scikit-build-core depends itself on pybind11 for its tests. So if I naively add it like it is done right now, we have an infinite recursion when evaluating. Is there a way around that? Depends on it, but without test dependencies? 

I think I need at least `(scikit-build-core.overrideAttrs(  finalAttrs: previousAttrs: { doTest = false; })`, but I still have the infinite recursion. Any tips ?
