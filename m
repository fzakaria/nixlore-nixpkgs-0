From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: use zstd distribution and bump to 2.1.251
Date: Wed, 26 Aug 2026 17:44:45 +0000
Message-ID: <556673.r5033254098@nixpkgs.nixlore.dev>
In-Reply-To: <556673@nixpkgs.nixlore.dev>
References: <556673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556673#pullrequestreview-5033254098
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR.  We need to ship both manifest files IMO.  The .zst.json has the checksum of the download for `fetchurl` and the original `manifest.json` should verify the *decompressed* binary.

Keeping only the zst manifest means a regenerated `.zst` upstream would ship silently, and let's be honest, we know that an agent might do something crazy over there someday :)  

If you apply my changes, you also need to re-generate the manifest.*.json files

I'd be happy to close #556625 in favor of this PR, though we could keep the `zst` change independent from a version bump as well? Not sure if that really buys us anything as other bumps would conflict either way I guess...
