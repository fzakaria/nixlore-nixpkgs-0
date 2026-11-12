From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ludusavi: don't install bundled fonts, fix darwin build
Date: Thu, 12 Nov 2026 18:32:23 +0000
Message-ID: <561055.c6832433103@nixpkgs.nixlore.dev>
In-Reply-To: <561055@nixpkgs.nixlore.dev>
References: <561055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561055#issuecomment-6832433103
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ludusavi` now includes `NotoSans-Regular`, is this wanted?

The package maintainer never replied back, but I did some investigating and it turns out that font never needed to be installed in the first place: the build never uses it. 

I tested it in a system without the font and nothing changed, ludusavi already have the font bundled.

It seems to have originated from the AUR build steps, that used to include it, and then [removed it here in 2022](https://aur.archlinux.org/cgit/aur.git/commit/?h=ludusavi&id=81cf634f0848c2d6a683694710fe6b6f6005bcfc) as drop unneeded dep.

Since we are touching ludusavi, I included a commit to fix darwin build and close https://github.com/NixOS/nixpkgs/issues/521419
