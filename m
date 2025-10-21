From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 21 Oct 2025 09:39:41 +0000
Message-ID: <452275.c3425661589@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3425661589
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way the tree-sitter grammars under `pkgs.tree-sitter-grammars.tree-sitter-<lang>` have no licenses set neither.
Also the ones under `python31Packages.tree-sitter-grammars.tree-sitter-vim`.

Otherwise we may use the generic `lib.licenses.free` license which evaluates to
```
{
  deprecated = false;
  free = true;
  fullName = "Unspecified free software license";
  redistributable = true;
  shortName = "free";
}
```
At the moment the `meta` attribute of grammars built here looks like this
```
{
  available = true;
  broken = false;
  identifiers = { ... };
  insecure = false;
  maintainers = [ ... ];
  name = "helix-tree-sitter-<lang>-<hash>";
  outputsToInstall = [ ... ];
  position = "/nix/store/<hash>-source/pkgs/by-name/he/helix/grammars.nix:19";
  unfree = false;
  unsupported = false;
}
```
Which means that by default it already sets `unfree = false`. Honestly I would leave everything at it is now.
