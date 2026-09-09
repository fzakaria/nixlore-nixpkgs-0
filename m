From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Wed, 09 Sep 2026 16:17:54 +0000
Message-ID: <552662.c5605089928@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5605089928
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's add a release note about
1. `__structuredAttrs= true` and `strictDeps` being always set.
2. `NIX_MIRRORS_${site}` becoming the official way to add custom mirror sites in addition to overriding mirror candidates.

The first is a backward incompatible change, and the latter is not considered backward incompatible (we currently don't guarentee the stability of the `<pkg>.overrideAttrs` interdface unless the behaviour is explicitly documented).
Nevertheless, I dont mind if you place them together under the "Backward incompatibility" section.

It would also be nice to document the new `NIX_MIRROR_${site}` behaviour in the Nixpkgs Reference Manual, but that's up to you.
I'm not particularly good at technical writing, and will give little suggestion on the documentation.

Both the release note and the Manual break lines after each sentence.
They use CommonMark, which drops single line breaks in text and glue lines together during rendering.
(For example, these lines will form a continuous paragraph, the empty line separating the paragraphs.)
