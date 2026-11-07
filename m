From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: Fix routinator build
Date: Sat, 07 Nov 2026 15:06:48 +0000
Message-ID: <584486.r5813099281@nixpkgs.nixlore.dev>
In-Reply-To: <584486@nixpkgs.nixlore.dev>
References: <584486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584486#pullrequestreview-5813099281
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine to me. binaries build and run, `nixosTests.routinator` passes, and `ldd` shows the correct dependencies.

tangent: it seems like upstream gets aws-lc from the default rustls backend, but they pull in `ring` for a tiiiiny bit of their own code. i wonder if they'd want to switch fully to aws-lc or fully to ring, since `ring` and `aws-lc-rs` both provide similar API and are mostly duplicates here.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
