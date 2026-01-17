From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: added schema to build-result
Date: Sat, 17 Jan 2026 21:27:22 +0000
Message-ID: <476453.c3764361284@nixpkgs.nixlore.dev>
In-Reply-To: <476453@nixpkgs.nixlore.dev>
References: <476453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476453#issuecomment-3764361284
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the pr I linked removed the validation, because of the hash mismatch issue this time it is upstreamed so it won't be a problem so long as you in the flake `input.nixpkgs.follows = "nixpkgs";`

This isn't right. If the validation were re-enabled and the content at the URL (for a given version) changed again, even with this PR applied, we would still have a problem in our CI because it would be impossible to build the FOD.

Arguably this is still an improvement (because it's a single point of truth, and because it's in-tree and therefore easier for us to fix)? Opinions welcome.
