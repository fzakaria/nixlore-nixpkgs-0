From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Wed, 27 May 2026 13:38:59 +0000
Message-ID: <454333.rc3311138238@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc3307049590@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc3307049590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3311138238
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix

Yeah, sorry, I also was getting a bit tired.

I don't have a strong opinion, but the way I'm understanding the purpose of PURLs, I'm seeing a weird disconnect here:

> For now my thinking is that whatever tool is extracting the provenance information from a nix structure could/should likely just get that information from the patches

I'm assuming you're implying that the patches themselves would have `meta.purl` each to consume.

Otherwise, and the less charitable interpretation, is that the tooling would have to extract the URLs and “get that information” (read: generate PURLs) from the patches. If that was the case, the same would apply to the package source's own PURLs, making this change unneeded. Which is why I'm thinking you meant `patches.[...].meta.purl`.

* * *

Forgive this abrupt tangent, but I've had this thought floating about in my mind since I thought about the problem space yesterday: for an hypothetical "new semantics mkDerivation", all "remote inputs" (i.e. that requires a fetch) like FODs should be described in a way that makes them actual “inputs” that can be overridden confidently, and more importantly, intrinsically introspectable, so they can be inspected.

... now back to the comment.

* * *

While I focused on patches, there is the broader concern that there is no way to list "all the 'remote' inputs for this derivation", other than heuristics after the fact from sifting through the `.drv` in the `--requisites` of the derivation. Unless I'm missing something.

So I guess from thinking a bit more and one night's sleep, I'm seeing that this comment chain really should have been: **We are still missing information about provenance, and is that something that matters regarding the intent behind PURLs in the broader ecosystem?** :thinking:
