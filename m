From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop ffmpeg_4
Date: Thu, 20 Aug 2026 09:41:00 +0000
Message-ID: <554358.c5354166482@nixpkgs.nixlore.dev>
In-Reply-To: <554358@nixpkgs.nixlore.dev>
References: <554358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554358#issuecomment-5354166482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I'm not a maintainer of `magicq` and I never was:

https://github.com/NixOS/nixpkgs/blob/fe061b43273f2fbe7a356635f6f0104e5709a700/pkgs/by-name/ma/magicq/package.nix#L97

2. This `friction` package is actually called `friction-graphics`, the `pname` of it is `friction` though - should be fixed in any case.
3. Similarly, the `mediastreamer2` package you refer to can be accessed via the attribute `linphonePackages.mediastreamer2`.

The true list of attributes & their maintainers is:

- `szurubooru` maintainers: [  ]
- `ndi` maintainers: [ @LostAttractor ]
- `magicq` maintainers: [ @Panakotta00 ]
- `karlyriceditor` maintainers: [ @DPDmancul ]
- `friction-graphics` maintainers: [ @socksy ]
- `linphonePackages.mediastreamer2` maintainers: [ @jluttine @Naxdy ]

Which was obtained with this command:
```sh
get-maintainers.sh szurubooru ndi magicq karlyriceditor friction-graphics linphonePackages.mediastreamer2
```
`get-maintainers.sh`
```sh
#!/usr/bin/env bash

# Example usage:
# ./get-maintainers.sh package1 package2 package3
# or from stdin:
# cat packages.txt | ./get-maintainers.sh
# echo -e "hello\ngit\nvim" | ./get-maintainers.sh

# Read packages from arguments or stdin
if [ $# -gt 0 ]; then
  # Packages provided as arguments
  packages=("$@")
else
  # Read packages from stdin
  mapfile -t packages
fi

# Build Nix array string
nix_array=""
for pkg in "${packages[@]}"; do
  # Skip empty lines
  [[ -z "$pkg" ]] && continue
  nix_array+="\"$pkg\" "
done

nix eval --impure --expr '
let
  pkgs = import <nixpkgs> {};

  getGithubHandle = maintainer:
    if maintainer ? github then
      "@${maintainer.github}"
    else
      maintainer.name or "unknown";

  # Helper to get nested attributes like "python3Packages.numpy"
  # Returns { found = true/false; threw = true/false; value = pkg or null }
  getNestedAttr = attrPath:
    let
      parts = builtins.filter builtins.isString (builtins.split "\\." attrPath);
      helper = attrs: path:
        if path == [] then { found = true; threw = false; value = attrs; }
        else if !builtins.isAttrs attrs then { found = false; threw = false; value = null; }
        else
          let
            attrName = builtins.head path;
            # Check if attribute exists first
            hasAttr = builtins.tryEval (attrs ? ${attrName});
          in
            if !hasAttr.success then
              { found = false; threw = true; value = null; }
            else if !hasAttr.value then
              { found = false; threw = false; value = null; }
            else
              let
                attrResult = builtins.tryEval (builtins.getAttr attrName attrs);
              in
                if !attrResult.success then
                  { found = false; threw = true; value = null; }
                else
                  helper attrResult.value (builtins.tail path);
    in
      helper pkgs parts;

  getMaintainers = attr:
    let
      pkgResult = getNestedAttr attr;
      pkg = pkgResult.value;
      # Try to access meta and maintainers
      metaResult = builtins.tryEval (
        if pkg != null && pkg ? meta && pkg.meta ? maintainers
        then pkg.meta.maintainers
        else []
      );
    in
      if pkgResult.threw || !metaResult.success then
        builtins.trace "WARNING: Package attribute \"${attr}\" throws an error (likely an alias or removed package)" null
      else if !pkgResult.found then
        builtins.trace "WARNING: Package attribute \"${attr}\" does not exist in nixpkgs" null
      else
        let
          maintainers = metaResult.value;
          handles = map getGithubHandle maintainers;
        in
          "- `${attr}` maintainers: [ ${builtins.concatStringsSep " " handles} ]";

  attrs = [ '"$nix_array"' ];
  results = map getMaintainers attrs;
  validResults = builtins.filter (x: x != null) results;
in
  builtins.concatStringsSep "\n" validResults
' --raw
```
I updated the list of maintainers in the main issue description.
