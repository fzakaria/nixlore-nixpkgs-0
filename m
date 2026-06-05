From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: add `apply` option
Date: Fri, 05 Jun 2026 16:43:30 +0000
Message-ID: <528474.c4633609676@nixpkgs.nixlore.dev>
In-Reply-To: <528474@nixpkgs.nixlore.dev>
References: <528474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528474#issuecomment-4633609676
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't #163601 solve this

Yes, `types.postTransform` is a much better approach and seems to be targeted at my use-case. At least once it's updated to support v2 types and propagate the sub-module & sub-option related functions:

The reason I opened this specifically for `submodule` is that `substSubModules` was resetting my type to a new submodule instance, without my `// { merge }` override. That happens here:
https://github.com/NixOS/nixpkgs/blob/1c60fcf543eb42d0b40b676fcce1d57935d012f5/lib/modules.nix#L1489-L1501
https://github.com/NixOS/nixpkgs/blob/1c60fcf543eb42d0b40b676fcce1d57935d012f5/lib/types.nix#L1531-L1538

`types.postTransform` avoids that by being its own type. However, does that mean that `fixupOptionType` wouldn't work correctly with it?\* I'd expect `substSubModules`, `getSubOptions`, etc to be handled intuitively.

_\*When it's wrapping a submodule or composite type of a submodule._
