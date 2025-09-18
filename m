From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: 1.200 -> 1.301
Date: Thu, 18 Sep 2025 01:36:46 +0000
Message-ID: <437011.r3236902292@nixpkgs.nixlore.dev>
In-Reply-To: <437011@nixpkgs.nixlore.dev>
References: <437011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437011#pullrequestreview-3236902292
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] **N/A** executables tested on ARCHITECTURE
- [x] any change of upstream are verified
- [ ] **N/A** the motives for any special packaging choices are documented
- [x] all depending packages build
- [ ] **N/A** patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] **N/A** patches that are remotely available are fetched rather than vendored

#### Comments

The version bump is fine. However, I have some suggestions regarding how the font is packaged:

> Updated to 1.301 - the new upstream release style just zips up the "fonts" folder of the source repo in to separate per-variant files - totally willing to change the implementation to another style but pulling directly from the git repo is significantly easier than downloading the multiple zips created by the new release script.

I recommend using the individual "per-variant" files instead. The release notes for `monaspace` v1.300 explain the rationale behind this packaging change:

> By popular request (and because it's actually quite sensible) we've split up the download packages in 1.3 so as to make it easy to download only the pieces you want. Most of the size of the packages comes from the NerdFonts builds. If that's not your cup of tea, then you won't need to download the NerdFont variants any longer.

I agree with this reasoning. Downloading roughly 800 MB of `nerdfont` files when a user might not want them seems unnecessary. Other distributions follow this practice, for example, Arch Linux (see https://repology.org/project/monaspace-font/versions).

#### Possible improvements

##### One - Inclusion of the `nerdfont`

> Also as a side note - should nixpkgs ship the upstream nerdfont variant that githubnext provides? Currently only the downstream Monaspice nerdfont is packaged in the nerd-fonts package set.

I believe nixpkgs should include it. The v1.200 release notes describe the one included in the `nerdfont` package as a "community-made Nerd Font for Monaspace," implying it’s not the official `nerdfont` variant. The one currently packaged in this derivation likely is the official one.

This could be addressed in this PR or a separate one, but including it would help keep users well served.

##### Two - Variants of `monaspace`

The `monaspace` superfamily includes five distinct typefaces: Argon, Krypton, Neon, Radon, and Xenon. It might be beneficial to expose these as separate package variants rather than bundling them together. Alpine Linux, for example, does this (https://repology.org/project/font-monaspace/versions).

This is a nice-to-have and could be implemented in a follow-up PR.
