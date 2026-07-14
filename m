From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] ld64: disable hardening again
Date: Tue, 14 Jul 2026 10:39:34 +0000
Message-ID: <536365.c4968253842@nixpkgs.nixlore.dev>
In-Reply-To: <536365@nixpkgs.nixlore.dev>
References: <536365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536365#issuecomment-4968253842
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched on hydra for direct (non dependency-failed) aarch64-darwin build failures in one of the latest nixpkgs evaluations ([1827148](https://hydra.nixos.org/eval/1827148)) for `Trace/BPT trap: 5` in the build logs. 208 of 1452 failures were caused by this issue, deduplicating on the drv hash to 177 unique failed derivations. There's also a lot more dependency failures that are probably caused by these packages failing.

Also some of these are already being addressed with the temporary fix by pending prs

table of 177 packages
| # | attribute | build | failed derivation |
|---|---|---|---|
| 1 | `SDL_net` | [336870390](https://hydra.nixos.org/build/336870390) | `SDL_net-1.2.8-unstable-2026-05-27` |
| 2 | `SDL_ttf` | [336870403](https://hydra.nixos.org/build/336870403) | `SDL_ttf-2.0.11-unstable-2026-07-05` |
| 3 | `SDL_sound` | [336870471](https://hydra.nixos.org/build/336870471) | `SDL_sound-1.0.3` |
| 4 | `allegro5` | [336872236](https://hydra.nixos.org/build/336872236) | `allegro-5.2.11.3` |
| 5 | `anvil-editor` | [336872795](https://hydra.nixos.org/build/336872795) | `anvil-editor-0.7` |
| 6 | `apcupsd` | [336872998](https://hydra.nixos.org/build/336872998) | `apcupsd-3.14.14` |
| 7 | `arduino-create-agent` | [336873306](https://hydra.nixos.org/build/336873306) | `arduino-create-agent-1.7.0` |
| 8 | `ares` | [336873324](https://hydra.nixos.org/build/336873324) | `ares-148` |
| 9 | `asap` | [336873592](https://hydra.nixos.org/build/336873592) | `asap-8.0.0` |
| 10 | `atuin-desktop` | [336874253](https://hydra.nixos.org/build/336874253) | `atuin-desktop-0.2.20` |
| 11 | `ausaxs` | [336874325](https://hydra.nixos.org/build/336874325) | `ausaxs-1.2.3` |
| 12 | `autoraise` | [336874458](https://hydra.nixos.org/build/336874458) | `autoraise-5.3` |
| 13 | `ballerburg` | [336875605](https://hydra.nixos.org/build/336875605) | `ballerburg-1.2.3` |
| 14 | `bazel` | [336875861](https://hydra.nixos.org/build/336875861) | `bazel-7.6.0` |
| 15 | `bitcoin` | [336876873](https://hydra.nixos.org/build/336876873) | `bitcoin-31.0` |
| 16 | `bitcoin-knots` | [336876880](https://hydra.nixos.org/build/336876880) | `bitcoin-knots-29.3.knots20260508` |
| 17 | `blueutil` | [336877165](https://hydra.nixos.org/build/336877165) | `blueutil-2.13.0` |
| 18 | `box2d_2` | [336877483](https://hydra.nixos.org/build/336877483) | `box2d-2.4.2` |
| 19 | `bsnes-hd` | [336877745](https://hydra.nixos.org/build/336877745) | `bsnes-hd-10.6-unstable-2024-10-21` |
| 20 | `caligula` | [336878391](https://hydra.nixos.org/build/336878391) | `caligula-0.5.0` |
| 21 | `cargo-watch` | [336878947](https://hydra.nixos.org/build/336878947) | `cargo-watch-8.5.3` |
| 22 | `cemu-ti` | [336879427](https://hydra.nixos.org/build/336879427) | `CEmu-2.0` |
| 23 | `cgterm` | [336879614](https://hydra.nixos.org/build/336879614) | `cg-term-1.7b2` |
| 24 | `choose-gui` | [336881696](https://hydra.nixos.org/build/336881696) | `choose-gui-1.5.0` |
| 25 | `clutter` | [336882350](https://hydra.nixos.org/build/336882350) | `clutter-1.26.4` |
| 26 | `comodoro` | [336882988](https://hydra.nixos.org/build/336882988) | `comodoro-0.1.2` |
| 27 | `contacts` | [336883174](https://hydra.nixos.org/build/336883174) | `contacts-1.1a-3` |
| 28 | `curseofwar-sdl` | [336884618](https://hydra.nixos.org/build/336884618) | `curseofwar-1.3.0` |
| 29 | `darktable` | [336884919](https://hydra.nixos.org/build/336884919) | `darktable-5.6.0` |
| 30 | `datadog-agent` | [336885028](https://hydra.nixos.org/build/336885028) | `datadog-agent-7.75.0` |
| 31 | `ddnet` | [336885259](https://hydra.nixos.org/build/336885259) | `ddnet-19.8.3` |
| 32 | `ddnet-server` | [336885262](https://hydra.nixos.org/build/336885262) | `ddnet-19.8.3` |
| 33 | `devpod-desktop` | [336885624](https://hydra.nixos.org/build/336885624) | `devpod-desktop-0.6.15` |
| 34 | `dgen-sdl` | [336885684](https://hydra.nixos.org/build/336885684) | `dgen-sdl-1.33` |
| 35 | `din` | [336885930](https://hydra.nixos.org/build/336885930) | `din-64.2` |
| 36 | `drawterm` | [336887387](https://hydra.nixos.org/build/336887387) | `drawterm-0-unstable-2026-06-27` |
| 37 | `easylpac` | [336887919](https://hydra.nixos.org/build/336887919) | `easylpac-0.8.0.3` |
| 38 | `elements` | [336888418](https://hydra.nixos.org/build/336888418) | `elements-23.3.3` |
| 39 | `ferrishot` | [336890104](https://hydra.nixos.org/build/336890104) | `ferrishot-0.2.0` |
| 40 | `fontforge-gtk` | [336891345](https://hydra.nixos.org/build/336891345) | `fontforge-20251009` |
| 41 | `foxotron` | [336891485](https://hydra.nixos.org/build/336891485) | `foxotron-2024-09-23-unstable-2026-03-20` |
| 42 | `gargoyle` | [336892211](https://hydra.nixos.org/build/336892211) | `gargoyle-2026.1.1` |
| 43 | `gcs` | [336892573](https://hydra.nixos.org/build/336892573) | `gcs-5.42.0` |
| 44 | `gdlv` | [336892621](https://hydra.nixos.org/build/336892621) | `gdlv-1.16.0` |
| 45 | `gearboy` | [336892654](https://hydra.nixos.org/build/336892654) | `gearboy-3.8.9` |
| 46 | `ghostie` | [336893202](https://hydra.nixos.org/build/336893202) | `ghostie-0.3.1` |
| 47 | `gimp2` | [336893340](https://hydra.nixos.org/build/336893340) | `gimp-2.10.38` |
| 48 | `go2tv` | [336897544](https://hydra.nixos.org/build/336897544) | `go2tv-2.1.0` |
| 49 | `goattracker` | [336897584](https://hydra.nixos.org/build/336897584) | `goattracker-2.77` |
| 50 | `goattracker-stereo` | [336897587](https://hydra.nixos.org/build/336897587) | `goattracker-stereo-2.77` |
| 51 | `godot` | [336897702](https://hydra.nixos.org/build/336897702) | `godot-4.7-stable` |
| 52 | `godotPackages.export-template` | [336897708](https://hydra.nixos.org/build/336897708) | `godot-template-4.7-stable` |
| 53 | `godotPackages.export-template-mono` | [336897713](https://hydra.nixos.org/build/336897713) | `godot-mono-template-4.7-stable` |
| 54 | `godotPackages_4_5.export-template` | [336897773](https://hydra.nixos.org/build/336897773) | `godot-template-4.5.1-stable` |
| 55 | `godotPackages_4_5.export-template-mono` | [336897777](https://hydra.nixos.org/build/336897777) | `godot-mono-template-4.5.1-stable` |
| 56 | `godotPackages_4_5.godot` | [336897785](https://hydra.nixos.org/build/336897785) | `godot-4.5.1-stable` |
| 57 | `godotPackages_4_6.export-template` | [336897789](https://hydra.nixos.org/build/336897789) | `godot-template-4.6.3-stable` |
| 58 | `godotPackages_4_6.export-template-mono` | [336897792](https://hydra.nixos.org/build/336897792) | `godot-mono-template-4.6.3-stable` |
| 59 | `godotPackages_4_6.godot` | [336897801](https://hydra.nixos.org/build/336897801) | `godot-4.6.3-stable` |
| 60 | `groestlcoin` | [336899068](https://hydra.nixos.org/build/336899068) | `groestlcoin-29.0` |
| 61 | `gtk4` | [336899371](https://hydra.nixos.org/build/336899371) | `gtk4-4.22.4` |
| 62 | `gzdoom` | [336899764](https://hydra.nixos.org/build/336899764) | `gzdoom-4.14.2` |
| 63 | `halloy` | [336899881](https://hydra.nixos.org/build/336899881) | `halloy-2026.7.2` |
| 64 | `hasciicam` | [336900003](https://hydra.nixos.org/build/336900003) | `hasciicam-2.5.0` |
| 65 | `haskellPackages.barbly` | [336903172](https://hydra.nixos.org/build/336903172) | `barbly-0.2.0.0` |
| 66 | `haskellPackages.bindings-GLFW` | [336903437](https://hydra.nixos.org/build/336903437) | `bindings-GLFW-3.3.9.3` |
| 67 | `haskellPackages.dtrace` | [336906456](https://hydra.nixos.org/build/336906456) | `dtrace-0.1` |
| 68 | `haskellPackages.h-raylib` | [336909348](https://hydra.nixos.org/build/336909348) | `h-raylib-5.6.0.0` |
| 69 | `haskellPackages.jsaddle-wkwebview` | [336911895](https://hydra.nixos.org/build/336911895) | `jsaddle-wkwebview-0.9.9.3` |
| 70 | `input-leap` | [336927072](https://hydra.nixos.org/build/336927072) | `input-leap-3.0.3` |
| 71 | `jogl` | [336927679](https://hydra.nixos.org/build/336927679) | `jogl-2.4.0` |
| 72 | `katvan` | [336928550](https://hydra.nixos.org/build/336928550) | `katvan-0.12.1` |
| 73 | `kdePackages.qtconnectivity` | [336929558](https://hydra.nixos.org/build/336929558) | `qtconnectivity-6.11.1` |
| 74 | `kdePackages.qtkeychain` | [336929576](https://hydra.nixos.org/build/336929576) | `qtkeychain-0.16.0` |
| 75 | `kdePackages.qtpositioning` | [336929601](https://hydra.nixos.org/build/336929601) | `qtpositioning-6.11.1` |
| 76 | `kdePackages.qtwebview` | [336929678](https://hydra.nixos.org/build/336929678) | `qtwebview-6.11.1` |
| 77 | `krillinai` | [336930710](https://hydra.nixos.org/build/336930710) | `krillinai-2.1.0` |
| 78 | `libsForQt5.qtconnectivity` | [336934243](https://hydra.nixos.org/build/336934243) | `qtconnectivity-5.15.19` |
| 79 | `libsForQt5.qtgamepad` | [336934261](https://hydra.nixos.org/build/336934261) | `qtgamepad-5.15.19` |
| 80 | `libsForQt5.qtkeychain` | [336934274](https://hydra.nixos.org/build/336934274) | `qtkeychain-0.16.0` |
| 81 | `libsForQt5.qtmacextras` | [336934280](https://hydra.nixos.org/build/336934280) | `qtmacextras-5.15.19` |
| 82 | `libsForQt5.qtlocation` | [336934282](https://hydra.nixos.org/build/336934282) | `qtlocation-5.15.19` |
| 83 | `libsForQt5.qtpositioning` | [336934301](https://hydra.nixos.org/build/336934301) | `qtpositioning-5.15.2` |
| 84 | `libsForQt5.qtpurchasing` | [336934302](https://hydra.nixos.org/build/336934302) | `qtpurchasing-5.15.19` |
| 85 | `libsForQt5.qtspeech` | [336934334](https://hydra.nixos.org/build/336934334) | `qtspeech-5.15.19` |
| 86 | `llpp` | [336939206](https://hydra.nixos.org/build/336939206) | `llpp-42` |
| 87 | `mactop` | [336944929](https://hydra.nixos.org/build/336944929) | `mactop-2.1.3` |
| 88 | `mame` | [336945149](https://hydra.nixos.org/build/336945149) | `mame-0.287` |
| 89 | `matrix-brandy` | [336945731](https://hydra.nixos.org/build/336945731) | `matrix-brandy-1.23.6` |
| 90 | `minizinc-ide` | [336947031](https://hydra.nixos.org/build/336947031) | `minizinc-ide-2.9.7` |
| 91 | `mjpegtoolsFull` | [336947161](https://hydra.nixos.org/build/336947161) | `mjpegtools-2.2.1` |
| 92 | `mlterm` | [336947289](https://hydra.nixos.org/build/336947289) | `mlterm-3.9.4` |
| 93 | `mono` | [336947591](https://hydra.nixos.org/build/336947591) | `mono-6.14.1` |
| 94 | `moonlight-qt` | [336947661](https://hydra.nixos.org/build/336947661) | `moonlight-qt-6.1.0` |
| 95 | `mpv-unwrapped` | [336948122](https://hydra.nixos.org/build/336948122) | `mpv-0.41.0` |
| 96 | `musikcube` | [336948700](https://hydra.nixos.org/build/336948700) | `musikcube-3.0.5` |
| 97 | `ncspot` | [336949249](https://hydra.nixos.org/build/336949249) | `ncspot-1.3.4` |
| 98 | `nesting` | [336949644](https://hydra.nixos.org/build/336949644) | `nesting-0.5.0` |
| 99 | `netbird-ui` | [336949683](https://hydra.nixos.org/build/336949683) | `netbird-ui-0.74.2` |
| 100 | `notes` | [336951445](https://hydra.nixos.org/build/336951445) | `notes-2.3.1` |
| 101 | `noti` | [336951452](https://hydra.nixos.org/build/336951452) | `noti-3.8.0` |
| 102 | `ocamlPackages.raylib` | [336955544](https://hydra.nixos.org/build/336955544) | `ocaml5.4.1-raylib-1.4.0` |
| 103 | `ocamlPackages_latest.raylib` | [336959409](https://hydra.nixos.org/build/336959409) | `ocaml5.5.0-raylib-1.4.0` |
| 104 | `ogre-next` | [336960512](https://hydra.nixos.org/build/336960512) | `ogre-next-3.0.0` |
| 105 | `ois` | [336960546](https://hydra.nixos.org/build/336960546) | `ois-1.5.1` |
| 106 | `opencascade-occt` | [336960925](https://hydra.nixos.org/build/336960925) | `opencascade-occt-7.9.3` |
| 107 | `opencascade-occt_7_6` | [336960932](https://hydra.nixos.org/build/336960932) | `opencascade-occt-7.6.2` |
| 108 | `opencascade-occt_7_6_1` | [336960936](https://hydra.nixos.org/build/336960936) | `opencascade-occt-7.6.1` |
| 109 | `openscenegraph` | [336961409](https://hydra.nixos.org/build/336961409) | `openscenegraph-3.6.5` |
| 110 | `pjsip` | [336977418](https://hydra.nixos.org/build/336977418) | `pjsip-2.16` |
| 111 | `plan9port` | [336978080](https://hydra.nixos.org/build/336978080) | `plan9port-0-unstable-2025-11-10` |
| 112 | `prs` | [336981124](https://hydra.nixos.org/build/336981124) | `prs-0.5.6` |
| 113 | `pugl` | [336981288](https://hydra.nixos.org/build/336981288) | `pugl-0-unstable-2024-10-06` |
| 114 | `python313Packages.anki-mac-helper` | [336983588](https://hydra.nixos.org/build/336983588) | `python3.13-anki-mac-helper-25.09.4` |
| 115 | `python313Packages.monosat` | [336996201](https://hydra.nixos.org/build/336996201) | `python3.13-monosat-1.8.0` |
| 116 | `python313Packages.pjsua2` | [336999933](https://hydra.nixos.org/build/336999933) | `pjsip-2.16` |
| 117 | `python313Packages.pyamg` | [337000935](https://hydra.nixos.org/build/337000935) | `python3.13-pyamg-5.3.0` |
| 118 | `python313Packages.pyinterp` | [337002001](https://hydra.nixos.org/build/337002001) | `python3.13-pyinterp-2025.8.1` |
| 119 | `python313Packages.pyobjus` | [337002646](https://hydra.nixos.org/build/337002646) | `python3.13-pyobjus-1.2.4` |
| 120 | `python313Packages.rubicon-objc` | [337006274](https://hydra.nixos.org/build/337006274) | `python3.13-rubicon-objc-0.5.3` |
| 121 | `python314Packages.anki-mac-helper` | [337015761](https://hydra.nixos.org/build/337015761) | `python3.14-anki-mac-helper-25.09.4` |
| 122 | `python314Packages.monosat` | [337028186](https://hydra.nixos.org/build/337028186) | `python3.14-monosat-1.8.0` |
| 123 | `python314Packages.pyinterp` | [337033960](https://hydra.nixos.org/build/337033960) | `python3.14-pyinterp-2025.8.1` |
| 124 | `python314Packages.pyobjus` | [337034602](https://hydra.nixos.org/build/337034602) | `python3.14-pyobjus-1.2.4` |
| 125 | `python314Packages.rubicon-objc` | [337038221](https://hydra.nixos.org/build/337038221) | `python3.14-rubicon-objc-0.5.3` |
| 126 | `qbittorrent-enhanced` | [337045806](https://hydra.nixos.org/build/337045806) | `qbittorrent-enhanced-5.2.1.10` |
| 127 | `qbittorrent` | [337045807](https://hydra.nixos.org/build/337045807) | `qbittorrent-5.2.2` |
| 128 | `quakespasm` | [337046696](https://hydra.nixos.org/build/337046696) | `quakespasm-0.96.3` |
| 129 | `quartz-wm` | [337046719](https://hydra.nixos.org/build/337046719) | `quartz-wm-1.3.2` |
| 130 | `redshift` | [337047564](https://hydra.nixos.org/build/337047564) | `redshift-1.12` |
| 131 | `root` | [337048759](https://hydra.nixos.org/build/337048759) | `root-6.40.00` |
| 132 | `rymdport` | [337054615](https://hydra.nixos.org/build/337054615) | `rymdport-3.9.1` |
| 133 | `sc2-smurf-detector` | [337056297](https://hydra.nixos.org/build/337056297) | `sc2-smurf-detector-0.1.2` |
| 134 | `schismtracker` | [337056441](https://hydra.nixos.org/build/337056441) | `schismtracker-20251014` |
| 135 | `scummvm` | [337056638](https://hydra.nixos.org/build/337056638) | `scummvm-2026.1.0` |
| 136 | `sfml` | [337057140](https://hydra.nixos.org/build/337057140) | `sfml-3.0.2` |
| 137 | `smpeg` | [337058287](https://hydra.nixos.org/build/337058287) | `smpeg-0.4.5` |
| 138 | `spacebar` | [337058869](https://hydra.nixos.org/build/337058869) | `spacebar-1.4.0` |
| 139 | `sss_code` | [337059663](https://hydra.nixos.org/build/337059663) | `sss_code-0.2.0` |
| 140 | `stash` | [337059807](https://hydra.nixos.org/build/337059807) | `stash-0.29.1` |
| 141 | `stirling-pdf-desktop` | [337060803](https://hydra.nixos.org/build/337060803) | `stirling-pdf-desktop-2.10.1` |
| 142 | `synergyWithoutGUI` | [337060947](https://hydra.nixos.org/build/337060947) | `synergy-1.14.6.19-stable` |
| 143 | `synergy` | [337060948](https://hydra.nixos.org/build/337060948) | `synergy-1.14.6.19-stable` |
| 144 | `teeworlds` | [337061779](https://hydra.nixos.org/build/337061779) | `teeworlds-0.7.5` |
| 145 | `teeworlds-server` | [337061782](https://hydra.nixos.org/build/337061782) | `teeworlds-0.7.5` |
| 146 | `termscp` | [337062060](https://hydra.nixos.org/build/337062060) | `termscp-1.1.1` |
| 147 | `texmacs` | [337067829](https://hydra.nixos.org/build/337067829) | `texmacs-2.1.5` |
| 148 | `timr-tui` | [337068323](https://hydra.nixos.org/build/337068323) | `timr-tui-1.9.0` |
| 149 | `toastify` | [337068831](https://hydra.nixos.org/build/337068831) | `toastify-0.5.4` |
| 150 | `tpnote` | [337069122](https://hydra.nixos.org/build/337069122) | `tpnote-1.26.4` |
| 151 | `transmission_4-mac` | [337069332](https://hydra.nixos.org/build/337069332) | `transmission-4.1.3` |
| 152 | `unar` | [337071342](https://hydra.nixos.org/build/337071342) | `unar-1.10.8` |
| 153 | `unpackerr` | [337087148](https://hydra.nixos.org/build/337087148) | `unpackerr-0.15.2` |
| 154 | `unshieldv3` | [337087186](https://hydra.nixos.org/build/337087186) | `unshieldv3-0.2.2` |
| 155 | `uzdoom` | [337087598](https://hydra.nixos.org/build/337087598) | `uzdoom-4.14.3` |
| 156 | `vault-tasks` | [337087772](https://hydra.nixos.org/build/337087772) | `vault-tasks-0.13.0` |
| 157 | `vulkan-tools` | [337091327](https://hydra.nixos.org/build/337091327) | `vulkan-tools-1.4.350.0` |
| 158 | `watchexec` | [337091626](https://hydra.nixos.org/build/337091626) | `watchexec-2.5.1` |
| 159 | `weylus` | [337092042](https://hydra.nixos.org/build/337092042) | `weylus-unstable-2025-10-08` |
| 160 | `wiiuse` | [337092215](https://hydra.nixos.org/build/337092215) | `WiiUse-0.15.6` |
| 161 | `xjadeo` | [337093739](https://hydra.nixos.org/build/337093739) | `xjadeo-0.8.15` |
| 162 | `xorg-server` | [337094050](https://hydra.nixos.org/build/337094050) | `xorg-server-21.1.24` |
| 163 | `shader-slang` | [337295658](https://hydra.nixos.org/build/337295658) | `shader-slang-2026.12.2` |
| 164 | `SDL_image` | [337371068](https://hydra.nixos.org/build/337371068) | `SDL_image-1.2.12-unstable-2026-07-05` |
| 165 | `gurk-rs` | [337371257](https://hydra.nixos.org/build/337371257) | `gurk-rs-0.9.3` |
| 166 | `mumble` | [337371656](https://hydra.nixos.org/build/337371656) | `mumble-1.5.901` |
| 167 | `balena-cli` | [337378236](https://hydra.nixos.org/build/337378236) | `balena-cli-25.1.6` |
| 168 | `libresprite` | [337389609](https://hydra.nixos.org/build/337389609) | `libresprite-1.2` |
| 169 | `whisper-cpp` | [337394095](https://hydra.nixos.org/build/337394095) | `whisper-cpp-1.8.7` |
| 170 | `whisper-cpp-vulkan` | [337394099](https://hydra.nixos.org/build/337394099) | `whisper-cpp-1.8.7` |
| 171 | `motrix-next` | [337396235](https://hydra.nixos.org/build/337396235) | `motrix-next-3.9.6` |
| 172 | `rquickshare` | [337396644](https://hydra.nixos.org/build/337396644) | `rquickshare-0.11.5` |
| 173 | `blender` | [337436688](https://hydra.nixos.org/build/337436688) | `blender-5.1.2` |
| 174 | `dorion` | [337436743](https://hydra.nixos.org/build/337436743) | `dorion-6.12.2` |
| 175 | `mkvtoolnix` | [337436988](https://hydra.nixos.org/build/337436988) | `mkvtoolnix-100.0` |
| 176 | `python313Packages.openusd` | [337437169](https://hydra.nixos.org/build/337437169) | `python3.13-openusd-26.05` |
| 177 | `python314Packages.openusd` | [337437258](https://hydra.nixos.org/build/337437258) | `python3.14-openusd-26.05` |
