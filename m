From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pycookiecheat: add optional dependencies
Date: Sun, 09 Nov 2025 03:27:27 +0000
Message-ID: <459709.c3507479473@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709#issuecomment-3507479473
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie Thanks. In fact I am not very familiar with nixpkgs' convention too. I think the absence of that package is not handled gracefully somehow, since it may cause `UnicodeDecodeError` instead of import error at run time (as shown as some issues in the upstream repository). Maybe it is good to add this package to the metadata of the upstream repository since it adds "alternative keyrings" as a additional features.

If `optional-dependencies` has been set, we can use `[ pycookiecheat ] ++ pycookiecheat.optional-dependencies.pygobject3` instead of `[ pycookiecheat pygobject3 ]`. This is more clear because it shows that why we need `pygobject3`, especially when another package only list `pycookiecheat` as its dependency.
