From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.minted: Cannot build LaTeX pdf
Date: Thu, 01 Oct 2026 17:07:14 +0000
Message-ID: <542483.c5936483064@nixpkgs.nixlore.dev>
In-Reply-To: <542483@nixpkgs.nixlore.dev>
References: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5936483064
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked briefly into this, and the best approach is to patch texlivePackages.minted in tlpdb-overrides.nix using the commit that fixes compatibility with Python 3.14. minted would remain at 3.7.0, but it should start working again. I suppose we could replacing it entirely with 3.8.0 but that's harder.

(My previous suggestion was wrong: minted is *only* distributed under texlivePackages, so it must be patched there.)
