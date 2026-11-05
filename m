From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide
Date: Thu, 05 Nov 2026 14:59:11 +0000
Message-ID: <583616.c6661231324@nixpkgs.nixlore.dev>
In-Reply-To: <583616@nixpkgs.nixlore.dev>
References: <583616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583616#issuecomment-6661231324
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to have been introduced by #583110: the Neovide source, Cargo vendor output and Skia source were all assigned the same hash.

The Neovide and Skia fetches consequently resolve to the same fixed-output store path. In my build, that path contained the Skia source, which has no Cargo.lock, so Cargo vendoring failed with the reported error. The Neovide source and Cargo vendor hashes need to be recalculated separately, the Skia hash should also be verified.

I also noticed that the PR did not check the boxes for tests run or compliance with the contribution and AI policies. Those unchecked boxes don’t establish whether testing or compliance occurred, but they leave that information unclear.
