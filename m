From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasilibc: fix override of fetchgit
Date: Tue, 10 Feb 2026 20:47:13 +0000
Message-ID: <489186.c3880626317@nixpkgs.nixlore.dev>
In-Reply-To: <489186@nixpkgs.nixlore.dev>
References: <489186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489186#issuecomment-3880626317
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d Interesting problem, overriding the `cacert` package. In theory the change looks good to me, but I have to check back in the repo if it is indeed common to use `buildPackages` (actually that's an alias to `pkgsBuildHost` I think) to avoid the issue o infinite recursion here --- that looks a bit like an impedance mismatch using a (undesired?) quirk in the cross compilation splicing scheme to avoid infinite recursion.
