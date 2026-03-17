From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] teapot: update src
Date: Tue, 17 Mar 2026 13:56:31 +0000
Message-ID: <471926.r3960981895@nixpkgs.nixlore.dev>
In-Reply-To: <471926@nixpkgs.nixlore.dev>
References: <471926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471926#pullrequestreview-3960981895
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

At the moment, the version of the `teapot` package that’s in the `release-25.11` branch references a few different Web resources that do not appear to work anymore. I was able to verify that that was the case by doing the following:

1. Create a file named `test-teapot-web-resources.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      # This commit is the tip of the release-25.11 branch at the moment.
      nixpkgsCommit = "cd883ce098f99526062e57e0878b718005c2e960";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0lxx29ifjzig6ml3fk04bw0ff72xbprxz40bm192v3b1xacwbx3f";
      };
      pkgs = import nixpkgsDirectory { };
      webResourcesToTest = pkgs.lib.lists.unique [
        pkgs.teapot.src
        (builtins.fetchurl pkgs.teapot.meta.homepage)
        (builtins.fetchurl pkgs.teapot.meta.changelog)
      ];
    in
    pkgs.runCommand "test-teapot-web-resources" { } ''
      mkdir -- "$out"
      ln \
        --symbolic \
        --target-directory="$out" \
        ${pkgs.lib.strings.escapeShellArgs webResourcesToTest}
    ''
    ```
1. Attempt to build that Nix expression by running the following command:

    ```bash
    nix-build --show-trace <path to test-teapot-web-resources.nix>
    ```
When I follow those instructions, here’s what happens:

<pre><samp>error:
       … while calling the 'derivationStrict' builtin
         at &lt;nix/derivation-internal.nix&gt;:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'test-teapot-web-resources'
         whose name attribute is located at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'test-teapot-web-resources'
         at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/test/Reproduce/test-teapot-web-resources.nix:22:7:
           21|     --target-directory="$out" \
           22|     ${pkgs.lib.strings.escapeShellArgs webResourcesToTest}
             |       ^
           23| ''

       … while calling 'concatMapStringsSep'
         at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/lib/strings.nix:261:13:
          260|   concatMapStringsSep =
          261|     sep: f: list:
             |             ^
          262|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/lib/strings.nix:262:5:
          261|     sep: f: list:
          262|     concatStringsSep sep (map f list);
             |     ^
          263|

       … while calling the 'map' builtin
         at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/lib/strings.nix:262:27:
          261|     sep: f: list:
          262|     concatStringsSep sep (map f list);
             |                           ^
          263|

       … while calling the 'foldl'' builtin
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/test/Reproduce/test-teapot-web-resources.nix:11:24:
           10|   pkgs = import nixpkgsDirectory { };
           11|   webResourcesToTest = pkgs.lib.lists.unique [
             |                        ^
           12|     pkgs.teapot.src

       … while calling anonymous lambda
         at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/lib/lists.nix:1857:25:
         1856|   */
         1857|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                         ^
         1858|

       … while evaluating a branch condition
         at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/lib/lists.nix:1857:28:
         1856|   */
         1857|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                            ^
         1858|

       … while calling the 'elem' builtin
         at /nix/store/0px9bnpjbgcgm1qnwg51vi8vj2mwmim7-source/lib/lists.nix:1857:31:
         1856|   */
         1857|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                               ^
         1858|

       … while calling the 'fetchurl' builtin
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/test/Reproduce/test-teapot-web-resources.nix:13:6:
           12|     pkgs.teapot.src
           13|     (builtins.fetchurl pkgs.teapot.meta.homepage)
             |      ^
           14|     (builtins.fetchurl pkgs.teapot.meta.changelog)

       error: unable to download 'https://github.com/museoa/teapot': HTTP error 404
</samp></pre>

I can confirm that this pull request fixes those issues by following those same instructions again, but using this Nix expression instead:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  # This commit is the commit from this pull request.
  nixpkgsCommit = "05b607302f4194f2bcb3b9d4b9507787f2df7cfb";
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
    sha256 = "0sr78n0yq6352ppw0h1c3pcqm4wmvf6mc88g5xarfxbbma99w74w";
  };
  pkgs = import nixpkgsDirectory { };
  webResourcesToTest = pkgs.lib.lists.unique [
    pkgs.teapot.src
    (builtins.fetchurl pkgs.teapot.meta.homepage)
    (builtins.fetchurl pkgs.teapot.meta.changelog)
  ];
in
pkgs.runCommand "test-teapot-web-resources" { } ''
  mkdir -- "$out"
  ln \
    --symbolic \
    --target-directory="$out" \
    ${pkgs.lib.strings.escapeShellArgs webResourcesToTest}
''
```
When I build the above Nix expression, it builds successfully which confirms that this pull request does indeed fix a few bugs with the `teapot` package.

---

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/c3070a298a3dbe838cf9f785396574117f09a91b/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

This pull request just fixes some bugs so I think that it is indeed acceptable for releases.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471926`
Commit: `05b607302f4194f2bcb3b9d4b9507787f2df7cfb`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- teapot

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
