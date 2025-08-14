From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: glibc 2.40-66 -> 2.42
Date: Thu, 14 Aug 2025 09:54:37 +0000
Message-ID: <431745.c3187848135@nixpkgs.nixlore.dev>
In-Reply-To: <431745@nixpkgs.nixlore.dev>
References: <431745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431745#issuecomment-3187848135
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I locally prepared an udpate to 2.42 in #379542, but didn't push it yet. It doesn't make sense to let Hydra build this branch if I know that a lot of stuff will break (GCCs require a patch to compile, only did so for v14 so far, LLVM will also need this probably).

I do intend to continue working on this after my vacation and submit this into 24.11.

Regarding the execstack issues: I've seen a bunch of visible regressions on 2.41, but the core problem looks like something that's fixable in upstream codebases which is what I'd push for. Also, there's now a tunable to work around the problem on closed-source apps.
