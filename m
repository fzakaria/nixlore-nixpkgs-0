From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare/maintainers: simplify `meta.position` predicate
Date: Wed, 22 Oct 2025 20:30:46 +0000
Message-ID: <454665.r3367449883@nixpkgs.nixlore.dev>
In-Reply-To: <454665@nixpkgs.nixlore.dev>
References: <454665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454665#pullrequestreview-3367449883
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off the dome rewrite to make this make more sense to me.

```nix
  relevantFilenames =
    let
      removeCommonPrefix = lib.removePrefix "${toString ../../..}/";
      matchPosition = lib.match "^([^:]+):[[:digit:]]+";
    in
    drv:
    let
      # Use ".meta.position" for cases when most of the package is defined in a "common" section
      # and the only place where reference to the file with a derivation the "pos" attribute.
      #
      # ".meta.position" has the following form:
      #   "pkgs/tools/package-management/nix/default.nix:155"
      #
      # We transform it to the following:
      #   [ "pkgs/tools/package-management/nix/default.nix" ]
      metaPosition = matchPosition (drv.meta.position or "");

      locations = lib.filter lib.isString [
        (drv.meta.maintainersPosition.file or null)
        (drv.meta.teamsPosition.file or null)
        ((lib.unsafeGetAttrPos "src" drv).file or null)
        ((lib.unsafeGetAttrPos "pname" drv).file or null)
        ((lib.unsafeGetAttrPos "version" drv).file or null)
        (if metaPosition == null then null else lib.head metaPosition)
      ];
    in
    lib.unique (map removeCommonPrefix locations);
```
