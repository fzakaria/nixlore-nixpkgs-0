From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tetrio: Insanely laggy after system rebuild, unstable branch (Wayland)
Date: Tue, 19 Aug 2025 04:55:31 +0000
Message-ID: <434903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434903
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

TETR.IO is very laggy. Like reaaallllllly laggy. Happening on Wayland, tried with Plasma 6 and Niri. Plasma 6 X11 works just fine. TETR.IO is installed with Home Manager, I tried with other NixOS generations and the same Home Manager configuration and it runs fine.

Started happening August the 18th, not happening with [tetrio_flatpak](https://github.com/axtloss/tetrio-flatpak)

### Steps to reproduce

1. Install TETR.IO from unstable branch
2. Get any Wayland session
3. Start TETR.IO (`tetrio` or the "TETR.IO" desktop entry)
4. lag

### Expected behaviour

It works fine???

### Screenshots

_No response_

### Relevant log output

```console
# jux note: i tried without TETR.IO PLUS as well
# jux note 2: idk how to get the web console thing output

[TETR.IO PLUS] Running under electron - polyfilling browser
(node:17721) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please use Object.assign() instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
[17721:0819/002254.414137:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[17721:0819/002254.414171:ERROR:electron/shell/browser/ui/file_dialog_linux_portal.cc:78] Failed to read portal version property
[TP LOG 04:22:55.458] GL > window settings {"title":"TETR.IO","icon":"/nix/store/648nv7ngq0jcn75zsg3v214gkbxbg6jy-tetrio-desktop-9/share/TETR.IO/app.asar/assets/icon.png","show":true,"width":1920,"height":1080,"fullscreen":true,"minWidth":800,"minHeight":400,"useContentSize":true,"backgroundColor":"#000000","fullscreenable":true,"webPreferences":{"nodeIntegration":false,"nodeIntegrationInSubFrames":false,"enableRemoteModule":false,"contextIsolation":false,"preload":"/nix/store/648nv7ngq0jcn75zsg3v214gkbxbg6jy-tetrio-desktop-9/share/TETR.IO/app.asar/preload.js","backgroundThrottling":false,"nativeWindowOpen":true,"disableBlinkFeatures":"PreloadMediaEngagementData,AutoplayIgnoreWebAudio,MediaEngagementBypassAutoplayPolicies","sandbox":false}} 
[TP LOG 04:22:55.492] IPC> Set up window 1 
[TP LOG 04:22:55.513] GL > loading tetrio plus scripts 
[TP LOG 04:22:55.513] GL > js: source/shared/migrate.js 
[TP LOG 04:22:55.513] GL > js: source/shared/tpse-sanitizer.js 
[TP LOG 04:22:55.514] GL > js: source/bootstrap/electron/migration.js 
[TP LOG 04:22:55.514] GL > js: source/bootstrap/domain-specific-storage-fetcher.js 
[TP LOG 04:22:55.514] GL > js: source/bootstrap/electron/createRewriteFilter.js 
[TP LOG 04:22:55.515] GL > js: source/lib/base64-recoder.js 
[TP LOG 04:22:55.515] GL > js: source/filters/skin/skin-tetriojs-filter.js 
[TP LOG 04:22:55.515] GL > [Sandboxed] createRewriteFilter UHD/HD forcer https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > [Sandboxed] createRewriteFilter Scale mode forcer https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > [Sandboxed] createRewriteFilter Advanced skin loader https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > js: source/filters/skin/skin-request-filter.js 
[TP LOG 04:22:55.516] GL > [Sandboxed] createRewriteFilter Custom skin https://tetr.io/res/skins/minos/connected.2x.png [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > [Sandboxed] createRewriteFilter Custom skin (ghost) https://tetr.io/res/skins/ghost/connected.2x.png [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > [Sandboxed] createRewriteFilter Animated skin https://tetr.io/res/skins/minos/connected.png?animated [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > [Sandboxed] createRewriteFilter Animated skin (ghost) https://tetr.io/res/skins/ghost/connected.png?animated [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > js: source/filters/bootstrap-filter.js 
[TP LOG 04:22:55.516] GL > [Sandboxed] createRewriteFilter Bootstrap.js hooks https://tetr.io/bootstrap.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.516] GL > js: source/filters/music-graph-hooks.js 
[TP LOG 04:22:55.517] GL > [Sandboxed] createRewriteFilter Music graph hooks https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.517] GL > js: source/filters/music/music-tetriojs-filter.js 
[TP LOG 04:22:55.517] GL > [Sandboxed] createRewriteFilter Tetrio.js Music https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.517] GL > js: source/filters/music/music-request-filter.js 
[TP LOG 04:22:55.517] GL > [Sandboxed] createRewriteFilter Music Request https://tetr.io/res/bgm/* [ 'enabledFor', 'onStart' ] 
[TP LOG 04:22:55.517] GL > js: source/filters/sfx/sfx-request-filter.js 
[TP LOG 04:22:55.517] GL > [Sandboxed] createRewriteFilter Sfx Request https://tetr.io/sfx/tetrio.opus.rsd* [ 'enabledFor', 'onStart' ] 
[TP LOG 04:22:55.517] GL > js: source/filters/bg/animated-bg-tetriojs-filter.js 
[TP LOG 04:22:55.518] GL > [Sandboxed] createRewriteFilter Tetrio.js Animated BG https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.518] GL > js: source/filters/bg/bg-request-filter.js 
[TP LOG 04:22:55.518] GL > [Sandboxed] createRewriteFilter Bg Request https://tetr.io/res/bg/* [ 'enabledFor', 'onStart' ] 
[TP LOG 04:22:55.518] GL > js: source/filters/bg/bg-tetriojs-filter.js 
[TP LOG 04:22:55.518] GL > [Sandboxed] createRewriteFilter Tetrio.js BG https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.518] GL > js: source/filters/touch-controls-tetriojs-filter.js 
[TP LOG 04:22:55.518] GL > [Sandboxed] createRewriteFilter Touch control hooks https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.518] GL > js: source/filters/emote-tab-tetriojs-filter.js 
[TP LOG 04:22:55.518] GL > [Sandboxed] createRewriteFilter Emote tabbing hooks https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.518] GL > js: source/filters/osd-request-filter.js 
[TP LOG 04:22:55.518] GL > [Sandboxed] createRewriteFilter OSD hooks https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.518] GL > js: source/filters/debug-tetriojs-filter.js 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Break the game hooks https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStart' ] 
[TP LOG 04:22:55.519] GL > js: source/filters/generic-texture-request-filter.js 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: board https://tetr.io/res/skins/board/generic/board.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: queue https://tetr.io/res/skins/board/generic/queue.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: grid https://tetr.io/res/skins/board/generic/grid.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_beam https://tetr.io/res/particles/beam.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_beams_beam https://tetr.io/res/particles/beams/beam.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_bigbox https://tetr.io/res/particles/bigbox.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_box https://tetr.io/res/particles/box.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_chip https://tetr.io/res/particles/chip.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_chirp https://tetr.io/res/particles/chirp.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_dust https://tetr.io/res/particles/dust.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_fbox https://tetr.io/res/particles/fbox.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_fire https://tetr.io/res/particles/fire.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_particle https://tetr.io/res/particles/particle.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_smoke https://tetr.io/res/particles/smoke.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_star https://tetr.io/res/particles/star.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: particle_flake https://tetr.io/res/particles/flake.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: rank_d https://tetr.io/res/league-ranks/d.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: rank_dplus https://tetr.io/res/league-ranks/d+.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: rank_cminus https://tetr.io/res/league-ranks/c-.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: rank_c https://tetr.io/res/league-ranks/c.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: rank_cplus https://tetr.io/res/league-ranks/c+.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: rank_bminus https://tetr.io/res/league-ranks/b-.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.519] GL > [Sandboxed] createRewriteFilter Texture asset: rank_b https://tetr.io/res/league-ranks/b.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_bplus https://tetr.io/res/league-ranks/b+.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_aminus https://tetr.io/res/league-ranks/a-.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_a https://tetr.io/res/league-ranks/a.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_aplus https://tetr.io/res/league-ranks/a+.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_sminus https://tetr.io/res/league-ranks/s-.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_s https://tetr.io/res/league-ranks/s.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_splus https://tetr.io/res/league-ranks/s+.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_ss https://tetr.io/res/league-ranks/ss.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_u https://tetr.io/res/league-ranks/u.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_x https://tetr.io/res/league-ranks/x.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_xplus https://tetr.io/res/league-ranks/x+.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: rank_z https://tetr.io/res/league-ranks/z.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: font_hun_png https://tetr.io/res/font/hun.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: font_hun_fnt https://tetr.io/res/font/hun.fnt* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: achievements https://tetr.io/res/achievements/icons.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith https://tetr.io/res/skins/board/zenith/base.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_2x https://tetr.io/res/skins/board/zenith/base.2x.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_rank https://tetr.io/res/skins/board/zenith/zenithrank.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_expert https://tetr.io/res/skins/board/zenith/expert.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_expert_2x https://tetr.io/res/skins/board/zenith/expert.2x.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_duoleft https://tetr.io/res/skins/board/zenith/duoleft.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_duoleft_2x https://tetr.io/res/skins/board/zenith/duoleft.2x.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_duoright https://tetr.io/res/skins/board/zenith/duoright.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_duoright_2x https://tetr.io/res/skins/board/zenith/duoright.2x.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_expert_duoleft https://tetr.io/res/skins/board/zenith/expert-duoleft.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_expert_duoleft_2x https://tetr.io/res/skins/board/zenith/expert-duoleft.2x.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_expert_duoright https://tetr.io/res/skins/board/zenith/expert-duoright.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: zenith_expert_duoright_2x https://tetr.io/res/skins/board/zenith/expert-duoright.2x.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: winter2022board https://tetr.io/res/skins/board/frosty2022/board.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: winter2022queue https://tetr.io/res/skins/board/frosty2022/queue.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: frosty2023board https://tetr.io/res/skins/board/frosty2023/board.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: frosty2023queue https://tetr.io/res/skins/board/frosty2023/queue.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: frosty2023grid https://tetr.io/res/skins/board/frosty2023/grid.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: frosty2023snowcaps https://tetr.io/res/frosty2023-snowcaps.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > [Sandboxed] createRewriteFilter Texture asset: grid https://tetr.io/res/skins/board/frosty2022/grid.png* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.520] GL > js: source/filters/winter-compat-filter.js 
[TP LOG 04:22:55.521] GL > [Sandboxed] createRewriteFilter Winter compat https://tetr.io/js/tetrio.js* [ 'enabledFor', 'onStop' ] 
[TP LOG 04:22:55.529] GL > TETR.IO PLUS window opened 
[TP LOG 04:22:55.529] IPC> Set up window 2 
[17721:0819/002255.625763:ERROR:content/browser/gpu/gpu_process_host.cc:957] GPU process exited unexpectedly: exit_code=8704
[17721:0819/002255.818641:ERROR:gpu/ipc/client/shared_image_interface_proxy.cc:138] Buffer handle is null. Not creating a mailbox from it.
[17721:0819/002255.818655:ERROR:cc/raster/one_copy_raster_buffer_provider.cc:296] Creation of StagingBuffer's SharedImage failed.
[17721:0819/002255.836191:ERROR:content/browser/gpu/gpu_process_host.cc:957] GPU process exited unexpectedly: exit_code=8704
[17721:0819/002256.038056:ERROR:content/browser/gpu/gpu_process_host.cc:957] GPU process exited unexpectedly: exit_code=8704
[TP LOG 04:22:57.034] IPC> Window 1 started navigation (https://tetr.io/) 
[TP LOG 04:22:57.653] GL > [Bootstrap.js hooks filter] Disabled, ignoring https://tetr.io/bootstrap.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:57.975] GL > [UHD/HD forcer filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:57.975] GL > [Texture asset: rank_z filter] Disabled, ignoring https://tetr.io/res/league-ranks/z.png 
[TP LOG 04:22:58.075] GL > [Scale mode forcer filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.175] GL > [Advanced skin loader filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.276] GL > [Music graph hooks filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.377] GL > [Tetrio.js Music filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.478] GL > [Tetrio.js Animated BG filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.579] GL > [Tetrio.js BG filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.680] GL > [Touch control hooks filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.780] GL > [Emote tabbing hooks filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.881] GL > [OSD hooks filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:58.982] GL > [Break the game hooks filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:59.083] GL > [Winter compat filter] Disabled, ignoring https://tetr.io/js/tetrio.js?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:59.691] GL > [Sfx Request filter] Disabled, ignoring https://tetr.io/sfx/tetrio.opus.rsd?hv=8b8e6ad57.c78915da1869.20250813T210002 
[TP LOG 04:22:59.691] GL > [Music Request filter] Disabled, ignoring https://tetr.io/res/bgm/kuchu-toshi.mp3 
[TP LOG 04:22:59.692] GL > [Texture asset: font_hun_fnt filter] Disabled, ignoring https://tetr.io/res/font/hun.fnt 
[TP LOG 04:22:59.698] GL > [Texture asset: particle_beam filter] Disabled, ignoring https://tetr.io/res/particles/beam.png 
[TP LOG 04:22:59.701] GL > [Texture asset: particle_bigbox filter] Disabled, ignoring https://tetr.io/res/particles/bigbox.png 
[TP LOG 04:22:59.702] GL > [Texture asset: particle_box filter] Disabled, ignoring https://tetr.io/res/particles/box.png 
[TP LOG 04:22:59.707] GL > [Texture asset: particle_chip filter] Disabled, ignoring https://tetr.io/res/particles/chip.png 
[TP LOG 04:22:59.709] GL > [Texture asset: particle_chirp filter] Disabled, ignoring https://tetr.io/res/particles/chirp.png 
[TP LOG 04:22:59.710] GL > [Texture asset: particle_dust filter] Disabled, ignoring https://tetr.io/res/particles/dust.png 
[TP LOG 04:22:59.710] GL > [Texture asset: particle_fire filter] Disabled, ignoring https://tetr.io/res/particles/fire.png 
[TP LOG 04:22:59.710] GL > [Texture asset: particle_fbox filter] Disabled, ignoring https://tetr.io/res/particles/fbox.png 
[TP LOG 04:22:59.710] GL > [Texture asset: particle_particle filter] Disabled, ignoring https://tetr.io/res/particles/particle.png 
[TP LOG 04:22:59.710] GL > [Texture asset: particle_smoke filter] Disabled, ignoring https://tetr.io/res/particles/smoke.png 
[TP LOG 04:22:59.710] GL > [Texture asset: particle_star filter] Disabled, ignoring https://tetr.io/res/particles/star.png 
[TP LOG 04:22:59.711] GL > [Texture asset: particle_beams_beam filter] Disabled, ignoring https://tetr.io/res/particles/beams/beam.png 
[TP LOG 04:22:59.711] GL > [Texture asset: zenith_2x filter] Disabled, ignoring https://tetr.io/res/skins/board/zenith/base.2x.png 
[TP LOG 04:23:00.066] GL > [Texture asset: font_hun_png filter] Disabled, ignoring https://tetr.io/res/font/hun.png 
[TP LOG 04:23:00.758] GL > [Texture asset: rank_bplus filter] Disabled, ignoring https://tetr.io/res/league-ranks/b+.png 
[TP LOG 04:23:01.413] GL > [Bg Request filter] Disabled, ignoring https://tetr.io/res/bg/31.jpg
```

### Additional context

I did switch back from Lix because it wasn't working upon rebuilding, don't see why that'd be related though but I thought I'd mention. In any case, I'm using regular Nix as of the issue happening.

`fastfetch`'s output:
```
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             j@jpc
          ▜███▙       ▜███▙  ▟███▛             -----
           ▜███▙       ▜███▙▟███▛              OS: NixOS 25.11 (Xantusia) x86_64
            ▜███▙       ▜██████▛               Host: Nitro AN515-46 (V1.09)
     ▟█████████████████▙ ▜████▛     ▟▙         Kernel: Linux 6.16.0
    ▟███████████████████▙ ▜███▙    ▟██▙        Uptime: 26 mins
           ▄▄▄▄▖           ▜███▙  ▟███▛        Packages: 2652 (nix-system), 1578 (nix-user), 23 (flatpak-)
          ▟███▛             ▜██▛ ▟███▛         Shell: zsh 5.9
         ▟███▛               ▜▛ ▟███▛          Display (CMN1521): 1920x1080 @ 144 Hz in 15" [Built-in]
▟███████████▛                  ▟██████████▙    WM: niri (Wayland)
▜██████████▛                  ▟███████████▛    Icons: breeze-dark [GTK2/3/4]
      ▟███▛ ▟▙               ▟███▛             Font: Noto Sans (10pt) [GTK2/3/4]
     ▟███▛ ▟██▙             ▟███▛              Cursor: breeze (24px)
    ▟███▛  ▜███▙           ▝▀▀▀▀               Terminal: kitty 0.42.2
    ▜██▛    ▜███▙ ▜██████████████████▛         Terminal Font: Hack-Regular (11pt)
     ▜▛     ▟████▙ ▜████████████████▛          CPU: AMD Ryzen 7 6800H (16) @ 4.79 GHz
           ▟██████▙       ▜███▙                GPU 1: NVIDIA Geforce RTX 3070 Ti Laptop GPU [Discrete]
          ▟███▛▜███▙       ▜███▙               GPU 2: AMD Radeon 680M [Integrated]
         ▟███▛  ▜███▙       ▜███▙              Memory: 3.58 GiB / 30.54 GiB (12%)
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              Swap: 0 B / 32.00 GiB (0%)
                                               Disk (/): 377.75 GiB / 790.33 GiB (48%) - btrfs
                                               Local IP (wlp4s0): 192.168.1.90/24
                                               Battery (AP21D8M): 100% [AC Connected]
                                               Locale: en_US.UTF-8
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`

### Notify maintainers

@wackbyte @huantianad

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434903
