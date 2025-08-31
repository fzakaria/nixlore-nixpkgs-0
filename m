From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Sun, 31 Aug 2025 18:47:13 +0000
Message-ID: <438727.c3240338840@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3240338840
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the same applies to the release branch. Also, "reading or removing `pytestFlagsArray` via overrideAttrs" is really a *very* special case, that can just never be guaranteed anyway. It would essentially mean that *no derivation argument could ever be changed*. What if somebody read `prevAttrs.version`? No version updates anymore! ;)

I would like to understand what the reason for backporting is, though. Is it to reduce conflicts when backporting other changes?
