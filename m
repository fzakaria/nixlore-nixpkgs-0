From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Mon, 07 Sep 2026 16:50:19 +0000
Message-ID: <468378.c5573623284@nixpkgs.nixlore.dev>
In-Reply-To: <468378@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#issuecomment-5573623284
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...prior to this PR, `allowUnfreePredicate` had a fairly well established signature `(String|License | [String|License]) -> Bool`, where `License` includes, at the least, the outputs of `mkLicense`;
> that this PR narrows the signature;
> trivially, this PR is a breaking change, but that's besides the point.

That was mostly the case but not always as I started working on this and #451424 (which introduced the enforcement of valid check-meta), but even that only check if it's an `(String|Attr | [String|Attr])`, I think I removed most cases where that was not the case, but could be that there were some I missed.

> what's the arrangement for the Nixpkgs User to communicate, in case of an `OR` license, which one (if any) they choose to opt into?

They don't, if they accepted one of the license in it that gets used.
       
> do we plan to ship a SAT solver for copyright, if not for semver?

I'm not planing to ship anything more complicated than what was included in this pr.

> I'm looking from outside and didn't read the diff, but my guess is the `allowUnfreePredicate` should remain a "visitor" with the old signature, and so `check-meta` should call it from within some kind of a license-tree-traversal boilerplate. Wbu  @jopejoe1?

`allowUnfreePredicate` and all the other license checks should be moved to `meta.problems`

> PS Can't resist pointing out the obvious irony of shipping a more elaborate copyright management logic at the same time as legalizing LLM outputs in the core project 🙃

Was working on this longer that that was such a prevalent topic in nixpkgs and TBH all these AI-contributes kinda take a way my fun on reviewing and writing prs. (NixOS is a hobby for me)
