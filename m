From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_9: switch to libxml2_13 that has patches for 5 CVEs
Date: Sun, 17 Aug 2025 22:16:19 +0000
Message-ID: <434331.c3194687270@nixpkgs.nixlore.dev>
In-Reply-To: <434331@nixpkgs.nixlore.dev>
References: <434331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434331#issuecomment-3194687270
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, can this be back ported?
> 
> Hmm that would be a good idea, but I don't have the capacity to do that. We'd need to backport #421740 (which is not as straightforward as putting a label on it)

https://github.com/NixOS/nixpkgs/blob/ad7196ae55c295f53a7d1ec39e4a06d922f3b899/pkgs/development/libraries/libxml2/default.nix#L54-L78
https://github.com/NixOS/nixpkgs/pull/425246

We have backports of the CVE fixes, which is all we need. 25.05 is globally stuck on a patched 2.13.8 libxml, because updating would be a breaking change. We don't need this override on 25.05 at all, and as such we basically already did all the relevant backports.
