From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 28 Aug 2025 04:56:44 +0000
Message-ID: <427145.c3231885082@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3231885082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Yes, it would.~~  Assuming the commits were based on staging-next to begin with, so that the Haskell's jobset wouldn't produce binaries that get trashed.  EDIT: err, actually not really, as staging-next would be producing a useless copy of `haskellPackages.*` anyway before you merge the haskell rebuilds into it, though the amount depends on mutual timing.

I suspect the interaction with `staging-next` is the biggest unresolved complication at this point.  It's basically the reason why we only have one `staging-next` (+ one for stable), together with everything sharing one pool of builders.  If the total rebuilds *including* `haskellPackages.*` won't be huge, it might be not too hard, but it will still need some coordination either way (a bit annoying to sync the workflows, I'd say), as merging both to master around the same time wouldn't be great.
