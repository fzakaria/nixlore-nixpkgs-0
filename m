From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 16:34:18 +0000
Message-ID: <428076.c3114121224@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3114121224
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the thing is, Lix is the one that can be relied upon for having the strictest semantics, but there's been historically many bugs found in CppNix immediately after a version becomes nixpkgs default, so it winds up being somewhat part of their QA which is a reason it probably needs to be tested also (I used to be involved in pkgs.nix upgrades for about two to three years). 

The integer overflow example is actually a happy accident caused by Lix running hardening flags in prod, not noticing we removed integer overflow, not learning we crashed on it for months, then being like "damn we can just ban it with a good error". I also backported that one to CppNix so the nix language simply doesn't have integer overflow in either implementation period. The other language features you could largely just catch with a parse check (or a linter! the reason we banned them was because they were unacceptable in nixpkgs for ages).
