From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: require GitHub handle (documentation)
Date: Tue, 02 Sep 2025 00:51:20 +0000
Message-ID: <437469.c3243476118@nixpkgs.nixlore.dev>
In-Reply-To: <437469@nixpkgs.nixlore.dev>
References: <437469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437469#issuecomment-3243476118
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's still correct, even after this and #437085; you don't need to be a maintainer to contribute. Although, I wonder if it should now have a caveat, for clarity?

Currently, serious contribution is more or less impossible when being barred from maintainer rights. Without a corresponding clarification in the documentation, committers are likely to refuse PRs involving new packages just because there is no maintainer entry in `meta`. However, the technically optimal solution for a contribution can involve new packages.

One example would be the unrolling of git sources involving submodules in order to improve source fetching. Putting all the necessary logic into the package which includes such a git repository is inferior with respect to maintenance and code reuse, so a better solution is to put it into a separate package that can be used by other packages. In this case, @GaetanLepage split the contribution it out into a separate package and generously took the maintenance responsibility. However, this cannot possibly be expected for every contribution, and for the resulting `git-unroll` package, `gm6k` would be a perfectly reasonable addition to the maintainer entry due to upstream authorship.

Another example are the link paths in `alsa-lib` plugins. A clean and robust solution to related issues is a wrapper _package_ that provides binaries with corrected link paths, `alsa-lib-with-plugins`, which in turn is currently only possible with a maintainer entry. Without the wrapper package, it was necessary to set the link paths from the calling environment, which is tedious for reverse dependencies with executables, and close unfeasible if the reverse dependencies provide shared libraries.

In both exemplary cases, limiting contribution to what is possible without adding new packages leads to obvious quality defects. Therefore, I would argue that contributing without maintaining is a rather artificial idea, not really congruent with real life needs.
