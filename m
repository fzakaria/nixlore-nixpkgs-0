From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prettier: adds lots of junk to Nix profile
Date: Wed, 22 Oct 2025 22:28:47 +0000
Message-ID: <453920.c3434406723@nixpkgs.nixlore.dev>
In-Reply-To: <453920@nixpkgs.nixlore.dev>
References: <453920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453920#issuecomment-3434406723
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other Node packages work fine with files mostly under `lib/node_modules/`, with executables added to `bin/` (and sometimes other stuff under `share/`, `include/`, etc.).  It would be surprising if that natural arrangement wouldn't also work for Prettier.

The linked commit in the last comment still adds `package.json` and `index.mjs` to the root.  If any other Node package also does this, with either file, there will be a conflict.  That is, two such packages couldn't be installed in the same profile, which would be a footgun.

I'm well short of a Nix expert, but I am still puzzled as to why we can't directly use `buildNodePackage` or the newer `buildNpmPackage`.  In fact, the suggestion that #412589 links as motivation was to use `buildNpmPackage` (https://github.com/NixOS/nixpkgs/pull/410507#issuecomment-2923141514), but the PR doesn't do that and instead adds a mass of bespoke code (such as an update Prettier script) for this one package.  It feels like the wrong approach, and the wrong direction.
