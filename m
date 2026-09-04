From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Fri, 04 Sep 2026 23:25:29 +0000
Message-ID: <468378.c5547598345@nixpkgs.nixlore.dev>
In-Reply-To: <468378@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#issuecomment-5547598345
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Moving the `allowUnfreePredicate` function signature convo from https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5338182086 to over here.

I believe there's a case to be made that:

- ...prior to this PR, `allowUnfreePredicate` had a fairly well established signature `(String|License | [String|License]) -> Bool`, where `License` includes, at the least, the outputs of `mkLicense`;
- that this PR narrows the signature;
- trivially, this PR is a breaking change, but that's besides the point.


Questions:

- [ ] what's the arrangement for the Nixpkgs User to communicate, in case of an `OR` license, which one (if any) they choose to opt into?
  - [ ] do we plan to ship a SAT solver for copyright, if not for semver? 
- [ ] I'm looking from outside and didn't read the diff, but my guess is the `allowUnfreePredicate` should remain a "visitor" with the old signature, and so `check-meta` should call it from within some kind of a license-tree-traversal boilerplate. Wbu  @jopejoe1?

PS Can't resist pointing out the obvious irony of shipping a more elaborate copyright management logic at the same time as legalizing LLM outputs in the core project 🙃
