From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Sat, 19 Jul 2025 08:52:22 +0000
Message-ID: <426525.c3092180592@nixpkgs.nixlore.dev>
In-Reply-To: <426525@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#issuecomment-3092180592
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can replace the missing file with nixos logos.

> I suggest seperate the package and assests to prevent building on user's computer.

Yeah I think replacing unfree assets with free assets to make the package free is a good idea, but NixOS logos may not be suitable for a background. I will figure this out after the upstream developers respond to the question about assets copyright issues.

If the assets are unfree, I am thinking of having the package `phira` free, and it has an overridable parameter that specifies the assets. If unset, free substitute assets will be used. And then we can have another package `phira-unfree`, defined as `phira.override { overrideAssets = somePackageContainingUnfreeAssets }`.

The names of the two packages may alternatively be `phira-free` and `phira` respectively. I personally think either naming is okay.
