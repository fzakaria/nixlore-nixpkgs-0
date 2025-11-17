From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Mon, 17 Nov 2025 17:45:25 +0000
Message-ID: <461699.r3470760563@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#pullrequestreview-3470760563
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for this patch. The CDDA stuff in Nixpkgs has been overdue for a rewrite for a while. 

The builders look good to me, but some comments regarding the layout and naming of the attributes:

1. The package attributes should follow the [package naming conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming), so `dark-days-ahead` or `dda` instead of `darkDaysAhead`. Same applies to BN and TLG, and UndeadPeople
2. We should keep the toplevel `cataclysm-dda` alias without warning, and point it directly to `cataclysm.darkDaysAhead.withTiles`. This would let us avoid deprecating the alias, and this is the most popular and obvious package out of the `cataclysm` set, so it is desirable to have it top-level.
3. I would rename `cataclysm` to something like `cataclysmPackages`, and also provide top level aliases for `cataclysm-dda`, `cataclysm-bn`, and `cataclysm-tlg`. This would would follow the convention of having the most common packages at the top level, with the more specific bits available for people who need it. It would also build the three packages on Hydra; otherwise, we need a `recurseIntoAttrs` on the `cataclysm` set.
