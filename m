From: "Adarsh-Me" <Adarsh-Me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: nav files need a stable id
Date: Mon, 21 Sep 2026 08:52:56 +0000
Message-ID: <564615.c5757857484@nixpkgs.nixlore.dev>
In-Reply-To: <564615@nixpkgs.nixlore.dev>
References: <564615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564615#issuecomment-5757857484
X-GitHub-Login: Adarsh-Me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to take this.

The nav generation is `doc/doc-support/include-to-nav.py`, which emits the group entries with ids and the file leaves without. My plan is to give each file leaf a stable `id` derived the same way the group ids are derived (from the include path / heading anchor rather than from the output URI), so that renaming a doc file keeps the identifier in `nav.json` stable and docs.nixos.org URLs don't silently move.

Two questions before I patch: should the id for a leaf be the same string used for the group (`{#anchor}` from the source heading) or a new namespaced form, and do you want the corresponding consumers in `nixos/doc/manual` / the site-side nav reader updated in the same PR or handled separately?
