From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Sat, 09 Aug 2025 05:17:29 +0000
Message-ID: <430848.c3170321393@nixpkgs.nixlore.dev>
In-Reply-To: <430848@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#issuecomment-3170321393
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a month had past since #424216 & I wanted version 0.9.0 with no merge or acknowledgement from the maintainer, I had assumed this package was abandoned hence trying to update the code to match more contemporary style (& how I would have done it had I been the sole maintainer). 

> It's reasonably common, **maybe not as common in code recently written**, but I don't necessarily see a compelling reason to migrate existing code away from it.

In seeing a clash of that style & not wanting to fight, I do not wish to to co-maintain with @sternenseemann so I have removed myself from `meta.maintainers` & all attempts to make the style more in line with other more recent Nixpkgs packages. I did however:

* move to `buildTopkg` which remove a lot of the no-longer-needed cruft related to manual `topkg` usage
* have a switch to pick fall back to version `0.8.0` (following the pattern in `ocamlPackages.eio` & others)
* continuing to use `fetchurl` but with the exact sha512 (over sha256+SRI) from OPAM match the exact tarball (meaning not the tarball contents as in `fetchzip`)
