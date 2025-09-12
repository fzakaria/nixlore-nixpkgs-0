From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Fri, 12 Sep 2025 23:57:00 +0000
Message-ID: <441204.c3287177862@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3287177862
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we make exclusion a constraint? `exclude.nu` would record the version at the time of the exclusion, but hackage2nix would render the package again when a new version is released (i.e. the constraint no longer applies).

Having a script to clean up useless entries in excluded-packages.json sounds better than having to run a script to re-add packages periodically.

With this you could almost be very aggressive and remove most of the broken packages, though it would have the flaw that a Hackage metadata revision wouldn't resurrect a package.
