From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Thu, 15 Oct 2026 09:49:57 +0000
Message-ID: <573155.c6189280116@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6189280116
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xophmeister That's very kind, appreciated :slightly_smiling_face: 

@nagy Your patch works for the most part, thanks for reminding me of the fixed-point variant of `mkDerivation` :bow: I found one more shortcoming with it, though (apart from the double build): When a user applies additional overrides (via `overrideAttrs`) to the main derivation, those don't carry over to the internal unchecked derivation. I think I've found a way to fix this, though. Currently waiting for `nixpkgs-review` to finish before pushing the patch. I'll include your commit as-is for proper attribution.

The double build is a bit annoying, too, as some eggs really do take quite some time to compile. I think I've found a nice way to carry my approach for re-using the no-check build result over to the new implementation, though. Coming up next then!
