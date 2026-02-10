From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Tue, 10 Feb 2026 17:08:39 +0000
Message-ID: <487791.c3879467443@nixpkgs.nixlore.dev>
In-Reply-To: <487791@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#issuecomment-3879467443
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't love having both versions together, since it doesn't really provide a version number.

**Not sure if it's a good idea**, but:

We could automatically compute it using semver.

1. We start nixfmt-tree at  `1.0.0`.

     currently, treefmt is at `2.4.0` and nixfmt is at `1.2.0`


2. Whenever any package has a version bump, we bump this one as well.

The rationale is: it depends on both packages, so whenever there's a bump on each package we should reflect it here.
But it doesn't make sense to try to have the version match any individual one.



Let's say treefmt 2.5.0 is released, then we bump nixfmt-tree to 1.1.0

if any package (treefmt or nixfmt) gets a major bump, we apply were as well
so if nixfmt goes to 2.0.0 (or treefmt goes to 3.0.0), then we bump nixfmt-tree to 2.0.0

-----


I know this is a bit odd. But it might make more sense for use cases such as repology.


And we at least have *a* version. It won't match any of the underlying packages versions, but at least it will get bumped accordingly.
