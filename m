From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.llama-cloud: 0.1.45 -> 1.6.0; upgrade dependents; drop deprecated packages
Date: Sat, 14 Mar 2026 16:36:26 +0000
Message-ID: <499644.c4060845563@nixpkgs.nixlore.dev>
In-Reply-To: <499644@nixpkgs.nixlore.dev>
References: <499644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499644#issuecomment-4060845563
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ouch, okay, let me fix those up. I assume each commit has to be able to build - does that mean that all of those updates have to be within a single commit?

I don't think that's a hard requirement. If the necessary changes are tightly coupled to the previous change, I'd consider adding them to the same commit, but if you need to bump more versions or need to make larger changes, I'd do those in separate commits (["one commit per logical unit"](https://github.com/NixOS/nixpkgs/blob/4f5227c3cd154525a0ccd7de1fe1fb697d5e03d0/CONTRIBUTING.md#commit-conventions)). Eval should always pass though.

Looking at the upstream repos of the broken packages, I'm not sure they'll be easy to fix as they still seem to depend on llama-cloud <1. Some of them have apparently been deprecated but llama-index still depends on them.
