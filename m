From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 23:15:38 +0000
Message-ID: <454333.rc3307418926@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc3307049590@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc3307049590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3307418926
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix

> > and the patch information doesn't need to be in the purl itself.
> 
> I tried to express this carefully, but apparently failed.

My bad, it's late here :). I now see the relevance in your formatting :)

> > > Should patches be included in `purls` too?
> 
> I think I got confused with the list of `purls`, and thinking about the aggregation of the PURLs of a given component. In this case, I'm thinking about the fact we would be missing PURLs for the patches. Though they are vendored for `jq`, it would be more relevant for `fetchpatch`'d patches.

Right. While I now see your point (I think :) ), I don't see a super obvious use case for this information. For now my thinking is that whatever tool is extracting the provenance information from a nix structure could/should likely just get that information from the patches, and wouldn't benefit from encoding something in the `purls`. But if somehow a derivation included a patch that 'represents introducing a whole separate component', I could see adding a purl for that component in the `purls`, I think, yes.
