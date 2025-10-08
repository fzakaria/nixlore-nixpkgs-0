From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: try all manifests until one succeeds, zed-editor: 0.204.5 -> 0.206.7
Date: Wed, 08 Oct 2025 13:51:24 +0000
Message-ID: <449845.c3381651554@nixpkgs.nixlore.dev>
In-Reply-To: <449845@nixpkgs.nixlore.dev>
References: <449845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449845#issuecomment-3381651554
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some digging I suspect the source of the issue has never been the ordering (although strictly speaking, `Path.glob` does indeed not guarantee any order)... The failing dependency in question, candle-book, is explicitly excluded by its workspace manifest but still specifies the edition to be inherited from the workspace (which is the source of the cargo metadata failure). Might not need a staging PR or fix in fetchCargoVendor after all then, checking if we can do with some patching here.

Edit: this is not patchable as of now, because it would have to occur after fetchCargoVendor staging but before the final output; the solution as proposed by this PR appears to be the best solution I can think of immediately
