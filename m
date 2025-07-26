From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ericw-tools:_=E2=80=9Cno_backend_available=E2=80=9D_error_when_?= =?utf-8?q?running_`light`?=
Date: Sat, 26 Jul 2025 23:37:09 +0000
Message-ID: <428726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428726
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When you try to build a Quake map’s lighting using the `light` executable, the `light` executable will crash with this error:

<pre><samp>************ ERROR ************
no backend available
</samp></pre>

### Steps to reproduce

1. Create a file named `ericw-tools-test.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "0c299dd1a2f28a2e90c58abbbef133bb97e77fa6";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "02kvbwzdqzcvwl33m1gfzn0cil2i9clia0b7w6vyga03gsdr7bij";
      };
      pkgs = import nixpkgsTarball { };
    in
    pkgs.runCommandWith
      {
        name = "ericw-tools-test";
        derivationArgs = {
          src = pkgs.fetchzip {
            url = "https://github.com/lavenderdotpet/LibreQuake/releases/download/v0.08-beta/dev.zip";
            hash = "sha256-X8UV+tPhVaSaVqgjs8bqkRNxdakfsoMagEq8YWJ0OgU=";
          };
          nativeBuildInputs = [ pkgs.ericw-tools ];
        };
      }
      ''
        cd "$src/maps/src/e0"
        mkdir "$out"

        qbsp e0m1.map "$out/e0m1.bsp"
        vis "$out/e0m1.bsp"
        light "$out/e0m1.bsp"
      ''
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build <path to ericw-tools-test.nix>
    ```
### Expected behaviour

The `light` executable finishes successfully (with an exit status of zero).

### Screenshots

_No response_

### Relevant log output
```console
$ nix-build ericw-tools-test.nix
this derivation will be built:
  /nix/store/icxpb27zgk5b84phmqhbn543mggg3mm3-ericw-tools-test.drv
building '/nix/store/icxpb27zgk5b84phmqhbn543mggg3mm3-ericw-tools-test.drv'...
---- qbsp / ericw-tools  ----
Input file: e0m1.map
Output file: /nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.bsp

---- LoadMapFile ----
         5095 faces
          841 brushes
          357 entities
           64 unique texnames
         1240 texinfo

*** WARNING 01: No valid WAD filenames in worldmodel
Processing hull 0...
---- Brush_LoadEntity ----
          716 brushes
           66 detail
          791 planes
---- CSGFaces ----
         4737 brushfaces
         4146 csgfaces
         3868 mergedfaces
---- SolidBSP ----
         3757 split nodes
         1357 solid leafs
         2142 empty leafs
          149 water leafs
          110 detail leafs
            0 detail illusionary leafs
            0 detail fence leafs
            0 illusionary visblocker leafs
         8510 leaffaces
         7537 nodefaces
---- Portalize ----
         2401 vis leafs
         2401 vis clusters
         6563 vis portals
---- FillOutside ----
         1215 outleafs
---- MergeAll ----
         2708 mergefaces
---- SolidBSP ----
         1354 split nodes
          603 solid leafs
          599 empty leafs
           83 water leafs
           70 detail leafs
            0 detail illusionary leafs
            0 detail fence leafs
            0 illusionary visblocker leafs
         4450 leaffaces
         3438 nodefaces
---- Portalize ----
          682 vis leafs
          426 vis clusters
          993 vis portals
---- Tjunc ----
         3158 world edges
        10478 edge points
         2434 edges added by tjunctions
            0 faces added by tjunctions
---- MakeFaceEdges ----
---- GrowRegions ----
Processing hull 1...
Processing hull 2...
*** WARNING 16: Texture tek_flr3 not found
*** WARNING 16: Texture t_trim1ca not found
*** WARNING 16: Texture t_wall2a not found
*** WARNING 16: Texture sky5_blu not found
*** WARNING 16: Texture t_wall3a not found
*** WARNING 16: Texture t_trim2ba not found
*** WARNING 16: Texture aqf049 not found
*** WARNING 16: Texture met_mt3_rect not found
*** WARNING 16: Texture ecop1_1 not found
*** WARNING 16: Texture t_trim1d not found
*** WARNING 16: Texture t_tech06 not found
*** WARNING 16: Texture t_trim1ba not found
*** WARNING 16: Texture w94_1 not found
*** WARNING 16: Texture t_wall05 not found
*** WARNING 16: Texture t_trim1aa not found
*** WARNING 16: Texture doortrak2 not found
*** WARNING 16: Texture doortrak1 not found
*** WARNING 16: Texture rw33b_1 not found
*** WARNING 16: Texture met_lbrn_flat not found
*** WARNING 16: Texture met_brn_flat not found
*** WARNING 16: Texture *slimeskip not found
*** WARNING 16: Texture *slime2 not found
*** WARNING 16: Texture aqsupp03 not found
*** WARNING 16: Texture aqtrim03 not found
*** WARNING 16: Texture t_flat02 not found
*** WARNING 16: Texture met_gry_slat not found
*** WARNING 16: Texture met_lbrn_slat not found
*** WARNING 16: Texture t_wall2b not found
*** WARNING 16: Texture t_metalsheeta not found
*** WARNING 16: Texture +0sliptop not found
*** WARNING 16: Texture +0blink not found
*** WARNING 16: Texture aqpipe05 not found
*** WARNING 16: Texture comp1_4 not found
*** WARNING 16: Texture comp1_3 not found
*** WARNING 16: Texture compbase not found
*** WARNING 16: Texture comp1_6 not found
*** WARNING 16: Texture comp1_8 not found
*** WARNING 16: Texture may_drt1_2 not found
*** WARNING 16: Texture may_rck1_3 not found
*** WARNING 16: Texture med_bigdirt3 not found
*** WARNING 16: Texture *waterskip not found
*** WARNING 16: Texture *water0 not found
*** WARNING 16: Texture t_wall1ba not found
*** WARNING 16: Texture tek_lit2 not found
*** WARNING 16: Texture crate0_side not found
*** WARNING 16: Texture crate1_bottom not found
*** WARNING 16: Texture crate0_top not found
*** WARNING 16: Texture tlightrdfb not found
*** WARNING 16: Texture edoor01_1 not found
*** WARNING 16: Texture skip not found
*** WARNING 16: Texture trigger not found
*** WARNING 16: Texture flat_16_c not found
*** WARNING 16: Texture tek_lit1 not found
*** WARNING 16: Texture crate0_xs_sside not found
*** WARNING 16: Texture crate0_xs_tside not found
*** WARNING 16: Texture crate0_xs_top not found
*** WARNING 16: Texture clip not found
*** WARNING 16: Texture +0planet_a not found
*** WARNING 16: Texture +1planet_a not found
*** WARNING 16: Texture +0planet_b not found
*** WARNING 16: Texture +0planet_c not found
*** WARNING 16: Texture +1planet_c not found
*** WARNING 16: Texture metalstrip_1 not found
*** WARNING 16: Texture flat_16_l not found
---- WriteBSPFile ----
Wrote /nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.bsp
         1859 planes            37180
         4271 vertexes          51252
         1564 nodes             37536
          887 texinfo           35480
         3235 faces             64700
         3948 clipnodes         31584
          877 leafs             24556
         4256 marksurfaces       8512
        15178 surfedges         60712
         7689 edges             30756
           64 textures            260
              lightdata             0
              visdata               0
              entdata           18193

0.328 seconds elapsed
Peak memory usage: 34774504 (33.2M)
---- vis / ericw-tools  ----
running with 12 threads
testlevel = 4
LoadBSPFile: '/nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.bsp'
BSP is version 29
   682 leafs
   426 clusters
   993 portals
Calculating Base Vis:
0....1....2....3....4....5....6....7....8....9....
Calculating Full Vis:
0....1....2....3....4....5....6....7....8....9....
Expanding clusters...
average leafs visible: 86
c_noclip: 0
c_chains: 109788
visdatasize:9934  compressed from 58652
Writing /nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.bsp as BSP version 29
  0.0 seconds elapsed
---- light / ericw-tools  ----
Raytracing backend: BSP
running with 12 threads
LoadBSPFile: '/nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.bsp'
BSP is version 29
Loaded extended texinfo flags from /nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.texinfo
--- LoadEntities ---
213 entities read, 77 are lights.
--- OptionsSummary ---
    "dirt" was set to "1" from map
    "minlight_dirt" was set to "1" from map
    "bounce" was set to "1" from map
    "sunlight" was set to "300.000000" from map
    "sunlight_color" was set to "200 200 255" from map
    "sunlight2" was set to "50.000000" from map
    "sunlight_dirt" was set to "1.000000" from map
    "sunlight2_dirt" was set to "1.000000" from map
************ ERROR ************
no backend available
error: builder for '/nix/store/icxpb27zgk5b84phmqhbn543mggg3mm3-ericw-tools-test.drv' failed with exit code 1;
       last 25 log lines:
       > average leafs visible: 86
       > c_noclip: 0
       > c_chains: 109788
       > visdatasize:9934  compressed from 58652
       > Writing /nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.bsp as BSP version 29
       >   0.0 seconds elapsed
       > ---- light / ericw-tools  ----
       > Raytracing backend: BSP
       > running with 12 threads
       > LoadBSPFile: '/nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.bsp'
       > BSP is version 29
       > Loaded extended texinfo flags from /nix/store/0p0i46g81vnrcmfq124sgfwnqgnvi2sz-ericw-tools-test/e0m1.texinfo
       > --- LoadEntities ---
       > 213 entities read, 77 are lights.
       > --- OptionsSummary ---
       >     "dirt" was set to "1" from map
       >     "minlight_dirt" was set to "1" from map
       >     "bounce" was set to "1" from map
       >     "sunlight" was set to "300.000000" from map
       >     "sunlight_color" was set to "200 200 255" from map
       >     "sunlight2" was set to "50.000000" from map
       >     "sunlight_dirt" was set to "1.000000" from map
       >     "sunlight2_dirt" was set to "1.000000" from map
       > ************ ERROR ************
       > no backend available
       For full logs, run:
         nix-store -l /nix/store/icxpb27zgk5b84phmqhbn543mggg3mm3-ericw-tools-test.drv
$
```
### Additional context

It looks like this has been a problem ever since ad18876f21ee144c788d249082950d008bc72fc7 when the `ericw-tools` package was first added.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.805977.88983d4b665f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fw0ra797qv90xhr2033xbjlxv0520zaw-nixos-25.05/nixos`

### Notify maintainers

@astro

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428726
