From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 14:09:24 +0000
Message-ID: <507676.c4206871997@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4206871997
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the underlying architectural problem here is layer inversions, at least for some of them.
> It may not always be clear whether modules are in an "a uses b" relation or opposite, but for some of them, it's pretty clear.

Agreed, that's exactly the problem here!

The main question for me is: Is there a significant drawback to make the coupling of modules more loose in this, admittedly brut-ish way first?

It has the advantage of being relatively simple to implement and (hopefully) straight forward to verify in an almost mechanic manner.

Untangling the layer inversion between modules can be a more complicated discussion that at times requires domain specific knowledge (e.g. "does a always use b, or is there a component of b that might also use a"?)

And the incentives to work on that are not very high, as long as you have to eval with all of modules-list.nix anyway. Untangling them brute-ish could enable us to reap the benefits and then fix the layering as we iterate on minimal profiles (and presumably on tree-like import structures between the upper layers or such very soon). All while already having a few tests around that already then.
