From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual: init example packaging guide
Date: Fri, 03 Jul 2026 09:28:36 +0000
Message-ID: <537480.c4874773698@nixpkgs.nixlore.dev>
In-Reply-To: <537480@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480#issuecomment-4874773698
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a counter-proposal: Make the same guide but for a package contribution in Nixpkgs, because then you bypass the whole "but how do I get a Nixpkgs" issue since we're working locally in that case. And since its a contribution guide, it may as well live in the source instead of in the manual. This would answer the general question "how do I package a piece of software for Nixpkgs?" (in the sense of creating a recipe function).

Then do an independent guide on nix.dev which answers the more specific question "how do I package a piece of software *on top of Nixpkgs* for myself?" which can refer to that entry (gah, if it's in-tree we'll run into bitrotting links again... idk either, maybe we need a separate contributing manual that has no stable versions? Or should the decision to have contributing instructions exclusively in-tree be reverted?): list it as a prerequisite and augment it with a wrapper that obtains Nixpkgs by whatever is the nix.dev-canonical way of obtaining dependencies.

The advantage of doing it that way is that you can then make things such as a follow-up at the nix.dev level that will say "how do I add a custom package to my NixOS configuration". Arguably this can also be done in the NixOS manual, but then
- You'd need to refer from NixOS back to that nix.dev guide for making a custom package (oops, layer violation)
- NixOS would need to commit to a pinning tool

One way to get out of the conundrum would be building separate guides for vanilla Linux use cases, if that's enough of a priority.
