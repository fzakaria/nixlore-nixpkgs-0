From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] treewide: xorg namespace cleanup
Date: Sat, 10 Jan 2026 21:51:02 +0000
Message-ID: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds but 2 seem unfortunately unavoidable:
- nixos-install-tools
- tests.nixos-functions.nixos-test

if you go into the ci results -> "PR / eval /compare"  -> "Upload the comparison results", you can download the comparison.zip that the ci produced.
In there is a `changed-paths.json` that confirms that only these 2 packages need to be rebuild.

this is my fish script to rename all references
```fish
#!/usr/bin/env fish

set packagesjson (nix eval --impure --json --expr '
let
  lib = import ./lib;
in
import pkgs/servers/x11/xorg/default.nix (lib.mapAttrs (
  name: _:
  if name == "lib" then
    lib
  else if name == "config" then
    { allowAliases = false; }
  else
    name
) (__functionArgs (import pkgs/servers/x11/xorg/default.nix))) { }
' | jq)

for arg in $argv
    set oname $arg
    set nname (echo $packagesjson | jq -r .$oname)

    if test $nname = null
        echo (set_color red)warn:(set_color normal) unknown package xorg.$oname >&2
        continue
    end

    # skip problematic packages
    if string match -qr $nname font-encodings
        continue
    end
    if string match -qr $oname mkfontdir
        continue
    end

    echo $oname "->" $nname

    # replace basic xorg.$name references
    for file in (rg -F "xorg.$oname" --files-with-matches)
        # special cases
        sd -F "$oname = xorg.$oname;" "$nname = $nname;" $file

        # replace
        sd -F "xorg.$oname" "$nname" $file

        # fixup function arguments

        # prevent duplicate function args
        if grep -E " ($oname|$nname),\$" $file >/dev/null
            continue
        end

        if grep 'xorg\..' $file >/dev/null # case1: there is more so we can't just remove the function arg

            if grep ' xorg,$' $file >/dev/null
                sd ' xorg,$' " xorg,
                $nname," $file

            else if grep ' xorg ? .*,$' $file >/dev/null
                sd 'xorg( ? .*),$' "xorg\$1,
                $nname," $file

            else
                sd -F 'xorg,' "$nname,
                xorg," $file
            end

        else # case there is no more xorg..* so we can just replace the function arg
            sd 'xorg(| ? .*),.*$' "$nname," $file
        end
    end

    # rename top-level references to old names
    if test $oname != $nname
        for file in (rg " $oname\$" --files-with-matches)
            sd " $oname\$" " $nname" $file
        end

        for file in (rg -F " $oname #" --files-with-matches)
            sd -F " $oname #" " $nname #" $file
        end
        for file in (rg -F " $oname," --files-with-matches)
            sd -F " $oname," " $nname," $file
        end
        for file in (rg -F " $oname;" --files-with-matches)
            sd -F " $oname;" " $nname;" $file
        end
        for file in (rg -F " $oname ?" --files-with-matches)
            sd -F " $oname ?" " $nname ?" $file
        end
        for file in (rg -F "\${$oname}" --files-with-matches)
            sd -F "\${$oname}" "\${$nname}" $file
        end
        for file in (rg -F " $oname}" --files-with-matches)
            sd -F " $oname}" " $nname}" $file
        end
        for file in (rg -F "[ $oname ]" --files-with-matches)
            sd -F "[ $oname ]" "[ $nname ]" $file
        end
        for file in (rg -F "$oname.dev" --files-with-matches)
            sd -F "$oname.dev" "$nname.dev" $file
        end
        for file in (rg -F "$oname.out" --files-with-matches)
            sd -F "$oname.out" "$nname.out" $file
        end
        for file in (rg -F "$oname.lib" --files-with-matches)
            sd -F "$oname.lib" "$nname.lib" $file
        end
        for file in (rg -F "$oname.man" --files-with-matches)
            sd -F "$oname.man" "$nname.man" $file
        end
        for file in (rg -F "$oname.meta" --files-with-matches)
            sd -F "$oname.meta" "$nname.meta" $file
        end
        for file in (rg -F "$oname != null" --files-with-matches)
            sd -F "$oname != null" "$nname != null" $file
        end
        for file in (rg -F "$oname = $oname;" --files-with-matches)
            sd -F "$oname != $oname;" "$nname = $nname;" $file
        end
    end

    # restore some file that should not be touched
    git restore nixos/doc
    git restore doc
    git restore pkgs/development/haskell-modules/hackage-packages.nix
    git restore pkgs/xf/$nname

    nix fmt

    # commit changes
    if ! test -z (git diff | tr -d '\n ')
        git add .
        git commit --no-gpg-sign \
            -m "treewide: rename all references to xorg.$oname to $nname" \
            -m "this shouldn't create any rebuilds"
    end
end
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (no non-blacklisted rebuilds)
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478832
base-commit: b8e9f724e2575c2a21031c688e259e1d7ea22ff7
