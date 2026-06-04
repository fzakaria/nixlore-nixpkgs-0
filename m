From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 20:12:55 +0000
Message-ID: <511524.c4625735062@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4625735062
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up with parallel lgz pre-processing-only with a "reimplementation" of the module bundling in bash. It took <10 seconds on my machine to run this stage. I think it saves a few minutes (at the expense of ~1 GB more garbage-collectable storage space) as compared to the full leantar if you want to override the nixpkgs mathlib package source as a convenience; I had overlooked that aggressive in-derivation compression would be expensive for local development. At any rate, zstd dictionary should not outperform Hydra's xz if it has the full stream.
