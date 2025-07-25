From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: livebook
Date: Fri, 25 Jul 2025 15:11:12 +0000
Message-ID: <427329.c3118459090@nixpkgs.nixlore.dev>
In-Reply-To: <427329@nixpkgs.nixlore.dev>
References: <427329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427329#issuecomment-3118459090
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'll know for sure tomorrow.

The above is indeed the fix.  Now, we wait…

As for the other thing, Livebook seems to work fine using only `beamMinimal28Packages`.  I can't find any docs, but as far as I can tell, the only thing different with the `*Minimal*` package set is lack of support for wxWidgets and systemd, neither of which we use for Livebook.  We wouldn't be the first to do this—Akkoma also uses the minimal package set.

Doing this switch reduces Livebook's transitive closure size from 1.2GB to 0.2GB.  This doesn't say anything about the build deps, but I'm hoping for a similarly large reduction.  I'll mint the PR to do this change once master gets back into a good state.
