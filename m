From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: fix incorrect hash for CUDA 13.4
Date: Tue, 13 Oct 2026 23:27:11 +0000
Message-ID: <573779.c6157357371@nixpkgs.nixlore.dev>
In-Reply-To: <573779@nixpkgs.nixlore.dev>
References: <573779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573779#issuecomment-6157357371
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to find out why the hash changed:

> The repo marks .git_archival.txt as export-subst, so GitHub fills it in each time it generates the archive. One of its lines, ref-names, lists every branch and tag that currently points at the commit.
> -- Claude, probably

So as the branches and refs change it will continue to invalidate. This happens for a few other repos as well, so I'm looking at how we can address/fix that without breaking builds (for example, where templated files are used for version strings, etc.).

Also relevant:

- #84312
- #428377
