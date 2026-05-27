From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Wed, 27 May 2026 14:07:40 +0000
Message-ID: <454333.rc3311332073@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc3307049590@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc3307049590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3311332073
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix

> Otherwise, and the less charitable interpretation, is that the tooling would have to extract the URLs and “get that information” (read: generate PURLs) from the patches. If that was the case, the same would apply to the package source's own PURLs, making this change unneeded. Which is why I'm thinking you meant `patches.[...].meta.purl`.

Taking a step back, I think in the vast majority of use cases there is no need for purls for individual patches, so this feels a bit hypothetical - but yes I could see tools looking at `patches.[...].meta.purl`.

> there is the broader concern that there is no way to list "all the 'remote' inputs for this derivation", other than heuristics after the fact from sifting through the .drv in the --requisites of the derivation. Unless I'm missing something.

I don't think you're missing something, I indeed expect provenance analysis tools to need to sift through the --requisites of the derivation

> We are still missing information about provenance, and is that something that matters regarding the intent behind PURLs in the broader ecosystem?

We're still missing a few big pieces (notably being able to find the purl metadata of a requisite drv and analyzing "aggregate FODs" that collect many npm/cargo/mvn/... dependencies), and that definitely matters - though I'm not sure that's what you're trying to say?
