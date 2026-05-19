From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflas-ffpack, macaulay2: build with Accelerate on darwin
Date: Tue, 19 May 2026 18:03:36 +0000
Message-ID: <521859.c4490607074@nixpkgs.nixlore.dev>
In-Reply-To: <521859@nixpkgs.nixlore.dev>
References: <521859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521859#issuecomment-4490607074
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no experience with Apple stuff but I see a few instances in Nixpkgs where `Accelerate.framework` is avoided (or at least kept behind a `callPackage` flag) in favour of `pkgs.blas` i.e. OpenBLAS.

Yeah, I'm seeing similar things.  On the other hand, `by-name/ar/arpack/package.nix` seems to have undergone the same discussion at one point (see #367594), and seems to focus around "Why not?", especially given that Accelerate was officially supported (which is also the case here).  It also looks like they were going to do this when Darwin support was first added to `fflas-ffpack`, but were also getting a single (different) test failure (see [this comment](https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413055302)).
