From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] top-level/aliases: split into files by release
Date: Tue, 09 Sep 2025 17:55:14 +0000
Message-ID: <441492.c3271733787@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492#issuecomment-3271733787
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach entirely: If we provide the various `mkAlias` functions discussed in #441108, then maybe aliases should just be in `by-name` as:

```nix
{ mkRenameAlias, renamed-package }:
mkRenameAlias "25.11" renamed-package
```

This would also be considerably simpler to maintain script-wise, because "delete the whole folder" is rather simple to do, compared to dealing with these comments and replacement and whatnot.

Also, do we really want that huge `alias.nix` file? We should make aliases first-class.
