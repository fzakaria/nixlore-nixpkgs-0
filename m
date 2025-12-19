From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix-moretea: update dependencies for yarn2nix
Date: Fri, 19 Dec 2025 02:12:01 +0000
Message-ID: <465389.c3673165915@nixpkgs.nixlore.dev>
In-Reply-To: <465389@nixpkgs.nixlore.dev>
References: <465389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465389#issuecomment-3673165915
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually rebuilt awk-language-server, meshcentral, matrix-appservice-discord, mqtt-explorer, and sharedown with this change and `--check`. For all of them, I confirmed that the FODs are the same.

For awk-language-server, mqtt-explorer, and sharedown, the rebuild with `--check` revealed no issues.

For meshcentral, it is unreproducible due to [a tarball containing timestamps of directories](https://gist.github.com/mdaniels5757/88d3e64b817985d22a6952b8ce640eba). Because I can reproduce its unreproducability in master (and due to the nature of the issue), I'm confident I didn't cause this.

Similarly for matrix-appservice-discord, it's [a timestamp issue](https://gist.github.com/mdaniels5757/c3deea2f952cd47aad7bc4e25219c332), and the problem is also present on master.

I filed #472245 and #472246 for them.
