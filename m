From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Mark most BE Linux targets unsupported
Date: Fri, 26 Dec 2025 14:04:04 +0000
Message-ID: <473938.c3692916153@nixpkgs.nixlore.dev>
In-Reply-To: <473938@nixpkgs.nixlore.dev>
References: <473938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473938#issuecomment-3692916153
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh here's a bad actor: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gr/gren/package.nix#L54

Hmm... Let's not handle this via inspect patterns then. Will just make this:

```nix
platforms =
  (lib.lists.intersectLists (
    lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd
  ) lib.platforms.littleEndian)
  ++ [ "s390x-linux" ];
```

Not elegant, but oh well...

> Note that there's also a handful of packages referencing `nodejs.meta.platforms` directly in-tree, so putting `badPlatforms` here doesn't work either.

From skimming, all of them also seem to use `nodejs` during the build (makes sense), so `badPlatforms` should work, it just won't propagate into their `badPlatforms`.
