From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nix-tree
Date: Wed, 19 Aug 2026 22:54:04 +0000
Message-ID: <554305.c5348975118@nixpkgs.nixlore.dev>
In-Reply-To: <554305@nixpkgs.nixlore.dev>
References: <554305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554305#issuecomment-5348975118
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is indeed a problem with haskell packages in general https://github.com/NixOS/nixpkgs/issues/151347

i think ghc912 becoming default will help but i was just doing some local testing and even with `-fobject-determinism` i was still getting non-deterministic results sometimes

`-j1` makes this package deterministic but obviously you lose multi-threaded builds, you could apply that specifically to nix-tree but im unsure of the benefit of fixing on a package-by-package basis with a solution that doesn't really scale
