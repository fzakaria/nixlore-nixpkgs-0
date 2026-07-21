From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.64.0 -> 0.67.0
Date: Tue, 21 Jul 2026 06:31:40 +0000
Message-ID: <540920.c5030862927@nixpkgs.nixlore.dev>
In-Reply-To: <540920@nixpkgs.nixlore.dev>
References: <540920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540920#issuecomment-5030862927
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cool. Do you think these patches would be valuable upstream too?

I'm a committer on the ponyc project, and by policy we don't do any distro-specific changes to the sources.  I did in fact try.

We do have an [open request for rfc](https://github.com/ponylang/ponyc/discussions/5448) for how we could potentially pass linker flags via the cli - but that process hasn't started yet and can take months.

Until I see another distro or use-case for it I'm reticent to commit the time to that process - especially since all that would do is reduce the patching required - not eliminate it.

We would still need to patch for gencshim.

We would have to patch for the dynamic linker.

We would have to patch the cmake files more extensively.

... and we would have to maintain the same path lookups as before in wrapProgram.

I'm not hugely excited with the size of the patch in genexe.cc, but at least it's in one place.

Actually - if preferred I could move much of it out into a nix.cc file, and just put hooks in genexe and gencshim.

Functionally identical, but potentially easier for us to maintain in the future.
