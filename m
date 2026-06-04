From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 20:21:40 +0000
Message-ID: <511524.c4625793311@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4625793311
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here's an annoying suggestion: You could have a `compressLtars` parameter for the leanPackages.mathlib derivation which defaults to false, but that can be set to true for faster local development (`true` would use vanilla leantar, or an alternative approach).

(Even if you like the idea, I think I'd rather merge the present PR and leave the suggestion to a follow up.)

Edit: I see that this is a disk-transport tradeoff, since compressing ltars with zstd makes the final xz larger (374MiB vs 327MiB). And presumably the uncompressed ltars will be garbage-collected anyway by most people, so compressing seems like a bad tradeoff. Now I understand your benchmark @nadja-y, sorry for misunderstanding the key point at first.
