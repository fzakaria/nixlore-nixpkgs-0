From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] xxhash: set __structuredAttrs and strictDeps
Date: Sun, 19 Apr 2026 01:42:05 +0000
Message-ID: <511168.c4274948224@nixpkgs.nixlore.dev>
In-Reply-To: <511168@nixpkgs.nixlore.dev>
References: <511168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511168#issuecomment-4274948224
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be quite a big rebuild, though.
> 
> > Rebuild: linux 23442, darwin 12036

Indeed, your call if this should go to staging or not. This PR is on a merge-base, so you should be able to just switch it and merge. (If this PR goes to staging, for the staging-next PR you'll have to bypass the queue/checks and merge after making sure only the nixpkgs-vet strictDeps/__structuredAttrs checks are failing.)

If it helps (and it probably doesn't): about 1200 of those Darwin rebuilds will likely be rebuilt anyways. (ghostscript and cyrus_sasl, which are both broken on Darwin).
