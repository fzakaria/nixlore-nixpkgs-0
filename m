From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Thu, 25 Jun 2026 08:30:50 +0000
Message-ID: <524417.c4797316552@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4797316552
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Do we actually need to rebuild the entire infrastructure, including all package definitions?

No we don't need to rebuild the package definitions, they can theoretically be taken from pass. The problem is however that when I tested it, none of these did include the commits that allowed compatibility with passage. I included it mainly so it is easier to reproduce the pr.

I did thought about updating the extensions first, but that seemed to me like a chicken and egg problem. Should I do that first?

> That looks huge, really huge. 

I don't know how else to create the passthru to allow extensions. It is basically the same one that is used in pass, but changing the binary/directory name. The same is true for the patch. Is there a simpler way to reuse this from pass?

> I don't use any extensions to passage, so I don't really want to maintain complicated infrastructure around them.

Fair enough.


>You already can trivially achieve ability to use different age implementations that might differ in naming such as rage.

I will drop that commit then.

> Currently, passage derivation calculates extraPath according to its logic. I am fine with making it a function parameter, so you can override it. https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pa/passage/package.nix#L42

Hmm. That will definitely create smaller churn. One of the goals I had in mind was to create parity with pass, so user experience whenever one switches stays consistent. 

If maintainer burden is the bigger concern, l'll rewrite this using your suggestion in the coming days.
