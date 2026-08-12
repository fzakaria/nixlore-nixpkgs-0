From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: enable structuredAttrs for libc, move env variable into env for patchelf
Date: Wed, 12 Aug 2026 13:35:28 +0000
Message-ID: <551835.c5267542017@nixpkgs.nixlore.dev>
In-Reply-To: <551835@nixpkgs.nixlore.dev>
References: <551835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551835#issuecomment-5267542017
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, derivationWithMeta does not change with that config option, so minimal-bootstrap will not block flipping it.

Also, you're correct. The issue strictDeps solves is luckily sidestepped in minimal-bootstrap entirely, even when cross-within-bootstrap is merged. The executable PATH and the include/library path are always constructed separately in there, by hand.
