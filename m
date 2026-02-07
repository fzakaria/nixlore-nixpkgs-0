From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Sat, 07 Feb 2026 00:34:52 +0000
Message-ID: <485742.c3863148706@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3863148706
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 Not sure how you computed the package list, but it seems that there is way more than listed that are currently missing `pname` and/or `version`.

On 16f9cd995c243faab86916a45805c5548054c09b, I counted 2572 without a `pname` (with `version` set), and `1535` without both, for a total of `4107` packages affected (on staging, `1106`/`235`)

I used this script:
```nix
let
  pkgs = import ./. { config.allowAliases = false; };

  # Borrowed from maintainers/scripts/check-hydra-by-maintainer.nix
  inherit (pkgs) lib;
  inherit (lib) hasAttr;

  packagesWithInner =
    cond: prefix: set:
    (lib.flatten (
      lib.mapAttrsToList (
        name: pkg:
        let
          result = builtins.tryEval (
            if lib.isDerivation pkg && cond name pkg then
              [ "${prefix}${name}" ]
            else if
              pkg.recurseForDerivations or false || pkg.recurseForRelease or false
            # then packagesWith cond return pkg
            then
              packagesWithInner cond "${name}." pkg
            else
              [ ]
          );
        in
        if result.success then result.value else [ ]
      ) set
    ));

  packagesWith = trans: packagesWithInner trans "" pkgs;

  no-pname-and-version = name: pkg: !(hasAttr "pname" pkg) && (hasAttr "version" pkg);

  no-pname-only = name: pkg: !(hasAttr "pname" pkg) && !(hasAttr "version" pkg);

in {
  no-pname = builtins.length (packagesWith no-pname-only);
  no-pname-and-no-version = builtins.length (packagesWith no-pname-and-version);
}
```

- [package lists](https://gist.github.com/Sigmanificient/ffd14d40195a29ff0e3f54f0d0267dd4)
