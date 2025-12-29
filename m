From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Mon, 29 Dec 2025 13:53:51 +0000
Message-ID: <473846.c3696598166@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3696598166
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `postgre-sql` that I didn't touch, it seems that [the comment](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/generic.nix#L192) is misleading.

Evaluating the URL gives the same result, whether using rev = "refs/tags/... or tag = "...
```
 nix eval --impure --expr 'with import ./. {}; postgresql_18.src.url'
"https://github.com/postgres/postgres/archive/refs/tags/REL_18_1.tar.gz"
 nix eval --impure --expr 'with import <nixpkgs> {}; postgresql_18.src.url'
"https://github.com/postgres/postgres/archive/refs/tags/REL_18_1.tar.gz"
```
EDIT: I misunderstood the comment ! They want to be able to reference actual git commits from time to time.
