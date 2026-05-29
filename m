From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.git
Date: Fri, 29 May 2026 02:50:37 +0000
Message-ID: <523378.c4570036875@nixpkgs.nixlore.dev>
In-Reply-To: <523378@nixpkgs.nixlore.dev>
References: <523378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523378#issuecomment-4570036875
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, using

    depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.stdenv.cc ];

instead also seems to work (it at least builds) and avoids rebuilds in the non-cross case.
