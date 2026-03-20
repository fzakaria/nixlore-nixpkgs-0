From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch{url,zip}: use basename of URL without the query string as the default derivation name
Date: Fri, 20 Mar 2026 13:46:05 +0000
Message-ID: <500862.c4098072025@nixpkgs.nixlore.dev>
In-Reply-To: <500862@nixpkgs.nixlore.dev>
References: <500862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500862#issuecomment-4098072025
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current issue is actually very different from changing the default derivation name of VCS fetchers because (1) they are used at much more places than `fetchurl` and `fetchzip`, quite a few of which even already have `name` set, and (2) the proposals for changing the default derivation names in the two cases serve different practical purposes.

I can see that we can change the default names of fetchers in a multi-stage process: (1) add a fetcher argument to enable the new behavior and require all new packages to enable the option, (2) tree-wide adding this option for existing packages in `by-name`, (3) tree-wide adding this option for all other packages, (4) change the default value of this option to enable by default, (5) tree-wide unspecify this option for all packages, and (6) delete the option.

Step 3 and 4 are probably the most difficult as I imagine because they require a lot of testing and building. They should be much easier for `fetchurl` and `fetchzip` than the VCS fetchers, but the former also has a much less useful practical consequence than the latter.
