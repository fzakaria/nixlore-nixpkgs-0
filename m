From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reserve a top-level "alt" attrset for overlaying onto
Date: Wed, 15 Oct 2025 22:07:51 +0000
Message-ID: <452282.c3408487518@nixpkgs.nixlore.dev>
In-Reply-To: <452282@nixpkgs.nixlore.dev>
References: <452282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452282#issuecomment-3408487518
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is true. I think of overlays as the recommended way of deep-substituting dependencies of things that are already in Nixpkgs, not the way to add new things that aren't in the dependency tree.

Yeah, I feel like overlays are too often seen as the go-to way of doing anything with nixpkgs. Imo a more reasonable approach is to just leave nixpkgs alone and put custom packages in their own detached package set using `makeScope`/`makeScopeWithSplicing'`. This avoids accidental substitution of packages while still allowing referencing nixpkgs packages through the `scope.callPackage` API.

```nix
myPkgset = lib.makeScope pkgs.newScope (self: {
  foo = self.callPackage ./foo.nix { };

  bar = self.callPackage (
    { hello, foo, symlinkJoin }: 

    symlinkJoin {
      name = "bar";
      paths = [ hello foo ];
    }
  ) { };
});
```

This is a function that should be featured more prominently than overlays imo. Not many people know about it from my experience. To be fair it has many issues. If you need cross-compilation support, getting the undocumented `makeScopeWithSplicing'` to work with all the edge-cases is a major headache. It's much easier to get it right with overlays as long as you avoid the name-clashes, and you get variants like `pkgsLLVM`/`pkgsCross` etc. for free.
