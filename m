From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mado: init at 0.3.0
Date: Mon, 01 Sep 2025 14:52:24 +0000
Message-ID: <438541.c3242647750@nixpkgs.nixlore.dev>
In-Reply-To: <438541@nixpkgs.nixlore.dev>
References: <438541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438541#issuecomment-3242647750
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it's faster to install it with bin file instead of building from source

Technically, yes, but there's already a build farm called [Hydra](https://hydra.nixos.org) which does all of the building from source for free software.

Moreover, the [docs](https://github.com/NixOS/nixpkgs/blob/a3a32bae706fd9ec8ee8e963950814719d2569db/pkgs/README.md) dictate that you should build the app from source:

> Source-available software should be built from source where possible. Binary blobs risk supply chain attacks and vendored outdated libraries.

Hence my suggestion.

> Maybe I should add it to <cache.nixos.org>?

No idea what you mean. But if you meant that you want to make Hydra build the package so it can be substituted in with users, that's already the case. For a short summary about substitution, refer to [this section of the Nix manual](https://nix.dev/manual/nix/2.30/glossary.html?highlight=substitu#gloss-substitute) and maybe [this section of the nixpkgs readme](https://github.com/NixOS/nixpkgs/blob/683fd908649d912de37fc226543ef24182a3166b/README.md#continuous-integration-and-distribution). It's the thing that nix does when it logs "copying path '/nix/store/xyz-abc' from 'https://cache.nixos.org'`, for example while installing NixOS.

Also, when it comes to the review request, since I basically am the author of this derivation by now, I'll defer to anyone else who wants to review it since I am not going to be grading my own homework 😅
