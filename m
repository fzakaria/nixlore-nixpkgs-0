From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusePackages: eval and build
Date: Wed, 27 Aug 2025 07:58:09 +0000
Message-ID: <437198.c3227193126@nixpkgs.nixlore.dev>
In-Reply-To: <437198@nixpkgs.nixlore.dev>
References: <437198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437198#issuecomment-3227193126
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxalica could you elaborate why we need `fusePackages` if we have all of these (fuse2 and fuse3) exposed at the top-level already?
> 
> Would it be enough to just do `inherit (callPackage ...) fuse fuse2 fuse3;` or so?

`fusePackages` seems to be to workaround of the problem that `fuse3` and `fuse2` both depends on `fuse-common` which is one output of `fuse3`. The original author seems to be @primeos. Some context: https://github.com/NixOS/nixpkgs/pull/28409

I do not think it's really required now. And I lean towards removing `fuse2` at all (#150502). A 6year old library as default constantly traps me if I forget specify `fuse3` explicitly, and my program would silently lose many functionalities only supported since fuse3.
