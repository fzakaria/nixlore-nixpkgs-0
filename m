From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-freebsd.pkgsStatic.ghc: fix build
Date: Sun, 21 Dec 2025 12:21:14 +0000
Message-ID: <472361.c3678747957@nixpkgs.nixlore.dev>
In-Reply-To: <472361@nixpkgs.nixlore.dev>
References: <472361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472361#issuecomment-3678747957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something really really weird is going on!

I think the fact that isStatic makes buildInputs propagated is expected. I'm not exactly sure where it happens, but it is required, because the transitive dependencies will be needed at build time when they are static libraries.

> Related? #335703

Thanks for the hint about that. I was able to hack something together to make it past that configure check. The actual build of the compiler has started now (still running, not sure what else I will hit). This is probably not the correct thing to do in the end, but I'm trying to make it work first.
