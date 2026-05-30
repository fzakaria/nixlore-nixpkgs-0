From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.withPackages: treat texsource containers as regular outputs
Date: Sat, 30 May 2026 13:54:44 +0000
Message-ID: <525956.r4395469773@nixpkgs.nixlore.dev>
In-Reply-To: <525956@nixpkgs.nixlore.dev>
References: <525956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525956#pullrequestreview-4395469773
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch! But I suppose we can solve the problem at the source:

https://github.com/NixOS/nixpkgs/blob/e2eca55f2cd8e526577a968a818015d07e5fa32c/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix#L104-L113

The reason for hiding texsource was that I didn't want Hydra to build the source containers. However, Hydra doesn't build the `texlivePackages` subtree anyway because of `hydraPlatforms = [ ]`, so we can just declare texsource as output and be done with it.
