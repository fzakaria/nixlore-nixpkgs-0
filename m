From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.31 -> 0.5.0, add update script
Date: Sun, 22 Mar 2026 18:37:40 +0000
Message-ID: <495854.rc2971897218@nixpkgs.nixlore.dev>
In-Reply-To: <495854.rc2971879058@nixpkgs.nixlore.dev>
References: <495854@nixpkgs.nixlore.dev> <495854.rc2971879058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495854#discussion_r2971897218
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
> @@ -125,20 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            || (echo "${cmakeKey} differs from expected version!"; exit 1)
> -        '';
> -      in
> -      (versionCheck "OBJECTS" objects-version)
> -      + (versionCheck "OPENMSX" openmsx-version)
> -      + (versionCheck "OPENSFX" opensfx-version)
> -      + (versionCheck "TITLE_SEQUENCE" title-sequences-version)
> -    );

Since the versions aren't in the CMakelists.txt anymore, it can't verify it like this now. Suppose it could pull the version from the [assets.json](https://github.com/OpenRCT2/OpenRCT2/blob/v0.4.32/assets.json).

When trying to build with the original check:

```
error: Cannot build '/nix/store/2h5fj9pxin0q4s8jcrgvv3lp5mfcf27l-openrct2-0.4.32.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/l2g9912x0qzs2dqh8vpji4aqh16ambha-openrct2-0.4.32
       Last 50 log lines:
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.sbwind15.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.sbh3cac3.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.sbskys17.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.rkreml07.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.tnt3.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.sbh3cskl.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.rcorr04.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.waztec24.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.rkreml02.json
       >   inflating: source/data/object/rct2ww/scenery_small/rct2ww.scenery_small.waborg05.json
       >    creating: source/data/object/rct2ww/scenery_group/
       >   inflating: source/data/object/rct2ww/scenery_group/rct2ww.scenery_group.scgafric.json
       >   inflating: source/data/object/rct2ww/scenery_group/rct2ww.scenery_group.scgsamer.json
       >   inflating: source/data/object/rct2ww/scenery_group/rct2ww.scenery_group.scgnamrc.json
       >   inflating: source/data/object/rct2ww/scenery_group/rct2ww.scenery_group.scgaustr.json
       >   inflating: source/data/object/rct2ww/scenery_group/rct2ww.scenery_group.scgasia.json
       >   inflating: source/data/object/rct2ww/scenery_group/rct2ww.scenery_group.scgeurop.json
       >   inflating: source/data/object/rct2ww/scenery_group/rct2ww.scenery_group.scgartic.json
       > Archive:  /nix/store/d6697l8kxn9wmz1y0fm8pv2m1k83r9if-openmusic.zip
       >    creating: source/data/assetpack/
       >   inflating: source/data/assetpack/openrct2.music.cover.parkap
       >   inflating: source/data/assetpack/openrct2.music.alternative.parkap
       >    creating: source/data/object/official/music/
       >   inflating: source/data/object/official/music/openrct2.music.ragtime2.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.progressive.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.blizzard.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.extraterrestrial.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.fairground2.parkobj
       >   inflating: source/data/object/official/music/openrct2.audio.title.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.dodgems.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.rock4.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.acid.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.mystic.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.prehistoric.parkobj
       >   inflating: source/data/object/official/music/openrct2.music.galaxy.parkobj
       > Archive:  /nix/store/8hsiiynrrzhcsifk6aaj14a1f6bvwckk-opensound.zip
       >   inflating: source/data/assetpack/openrct2.sound.parkap
       >    creating: source/data/object/official/audio/
       >   inflating: source/data/object/official/audio/openrct2.audio.additional.parkobj
       > Archive:  /nix/store/nrqfqyh295hc8vw6masz874cgipii521-title-sequences.zip
       >   inflating: source/data/sequence/openrct2.parkseq
       >   inflating: source/data/sequence/rct1.parkseq
       >   inflating: source/data/sequence/rct1aa.parkseq
       >   inflating: source/data/sequence/rct1aall.parkseq
       >   inflating: source/data/sequence/rct2.parkseq
       > setting SOURCE_DATE_EPOCH to timestamp 1769855367 of file "source/data/object/rct2/terrain_edge/rct2.terrain_edge.wood_red.parkobj"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > OBJECTS differs from expected version!
```
