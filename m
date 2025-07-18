From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler: (make built) add libnuma paths to pkg db
Date: Fri, 18 Jul 2025 20:36:14 +0000
Message-ID: <426196.c3090651821@nixpkgs.nixlore.dev>
In-Reply-To: <426196@nixpkgs.nixlore.dev>
References: <426196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426196#issuecomment-3090651821
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could fix the `pkgsStatic` failure, but that doesn't change that this is clearly a bug. The package db tracks the relevant library and include directories for all libraries it links against except numa currently (for GHC >= 9.6 this is fixed by hadrian). This is relevant for some use cases (like GHC outside of stdenv) and prevents from other versions of dependencies leaking into invocations of GHC.

I hope to get to your PR soon, btw, sorry!
