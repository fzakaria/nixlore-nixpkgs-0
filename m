From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: drop fortify from device code
Date: Wed, 21 Oct 2026 03:05:09 +0000
Message-ID: <575156.c6306998148@nixpkgs.nixlore.dev>
In-Reply-To: <575156@nixpkgs.nixlore.dev>
References: <575156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575156#issuecomment-6306998148
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kilyanni Thanks for the review. The sandbox has no GPU, so the only test I could think of is grepping the device bitcode for `_chk`. It would not run on Hydra anyway, so I'd like to keep this PR as it is.

I agree that cc-wrapper is the root of this. But changing it would be a large change, and SYCL in nixpkgs is naturally built through the toolkit stdenv, so I think this PR covers it well enough for now.
