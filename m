From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 09:32:44 +0000
Message-ID: <598551.r6237006586@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#pullrequestreview-6237006586
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208093244.YCKG35d6Q1kYZVdivs-2mdt6y1ufdtFjrB9AQbnUkME@z>

Changes requested.

Lots of good changes here, thank you! A few nits in the code comments below, and two general comments:

- eduke32: ~the change looks right, but I haven't been able to test it as it looks like the source is offline.~ **Edit** The source is back online and I've confirmed this source builds now.
- uradvd: ~#596033 was my attempt at using `postCheckout` so the the `.git` directory could be deleted. Yours is much neater: it hadn't occurred to me that `make version` would print a version string on stdout where it could be parsed. However in that PR, the package maintainer seemed to prefer removing the package entirely over having the source FOD not include a `.git` directory.~ **Edit**: per discussion below and @AiyionPrime's request, I've raised #599788 to remove this package, so – assuming that PR gets merged – the changes to that package should be dropped here.
