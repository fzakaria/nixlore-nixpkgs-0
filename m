From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Sun, 21 Sep 2025 20:18:17 +0000
Message-ID: <444599.c3316239410@nixpkgs.nixlore.dev>
In-Reply-To: <444599@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#issuecomment-3316239410
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to clarify my plans regarding `libxml2`:

- `libxml2` is seeing a lot of CVEs recently. It requires a lot of maintenance to stay secure.
- As it stands, we do not have anyone particularly invested in `libxml2`, I am doing my best to pick up the slack.
- The upstream maintainer announced they would stop maintaining `libxml2` upstream by the end of 2025
- The `libxslt` upstream maintainer offered to take over `libxml2` maintenance
  - they *might not* backport security patches to all existing old versions (2.13 got an upstream backport just this week, but this seems not guaranteed)
  - we *could* piggy-back of gentoo and fetch their patches into our `libxml2`. I would reserve this as a backup plan, in case we have to back out of the 2.15 update. The other distros are all either on 2.15 already (arch), or on ancient versions they keep patching along.
  - i would *personally* prefer only supporting the latest (=2.15.x) version for 25.11, which makes this PR important to land before staging feature freeze (2025-10-04)
- 2.15 API changes are there and do cause breakage, but might be easier to resolve than the 2.13 -> 2.14 bump.
- If i can help it, i do not want to get stuck back-porting CVE fixes again (as @gepbird and I did for 25.05 to some degree)

cc @vcunat who chimed in about libxml2 things in the staging matrix chat
cc @jopejoe1 @leona-ya for release manager things - you want me to cross-post this in https://github.com/NixOS/nixpkgs/issues/444721 ?
