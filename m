From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Fri, 06 Feb 2026 23:54:02 +0000
Message-ID: <487791.c3863068473@nixpkgs.nixlore.dev>
In-Reply-To: <487791@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#issuecomment-3863068473
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this has:
```
$ nix-instantiate --eval -A nixfmt-tree.name
"treefmt-with-config"

$ nix-instantiate --eval -A nixfmt-tree.pname
"nixfmt-tree"

$ nix-instantiate --eval -A nixfmt-tree.version
"26.05pre-git"
```

As `name` is still inherited from the base `treefmt.withConfig` derivation.

I'm also not convinced that `lib.trivial.version` makes sense in a package; it feels like we're trying to shoe horn a version into something that is inherently not versioned.

My understanding is that `pname`+`version` and `name` without `version` exist as orthogonal tools for describing packages. `pname`+`version` are almost always the right choice, because we're usually packaging something from elsewhere. But `name` without `version` is often more accurate when dealing with things like ad-hoc non-package derivations or meta-wrappers that compose multiple things together.
