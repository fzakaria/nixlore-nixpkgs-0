From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng: drop ocaml <=4.08
Date: Wed, 05 Nov 2025 18:23:15 +0000
Message-ID: <427222.c3492708321@nixpkgs.nixlore.dev>
In-Reply-To: <427222@nixpkgs.nixlore.dev>
References: <427222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427222#issuecomment-3492708321
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it was about reducing maintenance burdens, then what exactly was the burden so that this change is at least better motivated. I don't see any burden at the moment...

Every single package in Nixpkgs is a burden. For hydra, for maintainers of core subsystems, stdenv, staging folks - they all have to deal with tons of breakage all the time.

Nixpkgs generally does *not* package "as many versions as possible" of a package. The goal is to package the latest version. For some packages additionally all supported versions. And for even fewer packages unsupported versions, which are still needed elsewhere.

Frankly, I have not seen a single package (set) with as many old, non-supported versions as `ocaml`. It was really time to clean up - and reading https://github.com/NixOS/nixpkgs/pull/427222#pullrequestreview-3333003790, I feel like we should remove even more of them.

> What was the point of this change?

Let me put it differently: Old versions should generally be removed *unless* there is a reason to keep them. So the question should really be: What would be the point of keeping them? This was essentially asked earlier and there was no clear answer to say "we need version X because of Y". If in doubt, remove it.
