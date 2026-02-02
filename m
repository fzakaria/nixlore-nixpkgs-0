From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no by-name overwrites
Date: Mon, 02 Feb 2026 01:41:36 +0000
Message-ID: <483820.c3832487242@nixpkgs.nixlore.dev>
In-Reply-To: <483820@nixpkgs.nixlore.dev>
References: <483820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483820#issuecomment-3832487242
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When grepping for by-name calls in all-packages, there are currently 143 instances:

by-name calls
```console
  alacritty-graphics = callPackage ../by-name/al/alacritty/package.nix { withGraphics = true; };
  cgal_5 = callPackage ../by-name/cg/cgal/5.nix { };
  mumps-mpi = callPackage ../by-name/mu/mumps/package.nix { mpiSupport = true; };
  ollama-cpu = callPackage ../by-name/ol/ollama/package.nix { acceleration = false; };
  ollama-rocm = callPackage ../by-name/ol/ollama/package.nix { acceleration = "rocm"; };
  ollama-cuda = callPackage ../by-name/ol/ollama/package.nix { acceleration = "cuda"; };
  ollama-vulkan = callPackage ../by-name/ol/ollama/package.nix { acceleration = "vulkan"; };
  davinci-resolve-studio = callPackage ../by-name/da/davinci-resolve/package.nix {
  gamescope-wsi = callPackage ../by-name/ga/gamescope/package.nix {
  forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
  git-credential-aol = callPackage ../by-name/gi/git-credential-email/git-credential-aol { };
  git-credential-gmail = callPackage ../by-name/gi/git-credential-email/git-credential-gmail { };
  git-credential-outlook = callPackage ../by-name/gi/git-credential-email/git-credential-outlook { };
  git-credential-yahoo = callPackage ../by-name/gi/git-credential-email/git-credential-yahoo { };
  git-msgraph = callPackage ../by-name/gi/git-credential-email/git-msgraph { };
  git-protonmail = callPackage ../by-name/gi/git-credential-email/git-protonmail { };
  rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
  bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
  gancioPlugins = recurseIntoAttrs (callPackage ../by-name/ga/gancio/plugins.nix { });
  glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
  plausible = callPackage ../by-name/pl/plausible/package.nix {
  avahi-compat = callPackage ../by-name/av/avahi/package.nix {
  dune_2 = callPackage ../by-name/du/dune/package.nix {
  dune_3 = callPackage ../by-name/du/dune/package.nix {
  lgogdownloader-gui = callPackage ../by-name/lg/lgogdownloader/package.nix { enableGui = true; };
  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
  clickhouse-lts = callPackage ../by-name/cl/clickhouse/lts.nix { };
  comet-gog_heroic = callPackage ../by-name/co/comet-gog/package.nix { comet-gog_kind = "heroic"; };
  tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
  tracy-glfw = callPackage ../by-name/tr/tracy/package.nix { withWayland = false; };
  tracy-wayland = callPackage ../by-name/tr/tracy/package.nix { withWayland = true; };
  gaugePlugins = recurseIntoAttrs (callPackage ../by-name/ga/gauge/plugins { });
  gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
  gitlab-workhorse = callPackage ../by-name/gi/gitlab/gitlab-workhorse { };
  gnome-panel-with-modules = callPackage ../by-name/gn/gnome-panel/wrapper.nix { };
  goattracker-stereo = callPackage ../by-name/go/goattracker/package.nix {
  incus-lts = callPackage ../by-name/in/incus/lts.nix { };
  jamesdsp-pulse = callPackage ../by-name/ja/jamesdsp/package.nix {
  netcap-nodpi = callPackage ../by-name/ne/netcap/package.nix {
  sshd-openpgp-auth = callPackage ../by-name/ss/ssh-openpgp-auth/daemon.nix { };
  openvswitch-dpdk = callPackage ../by-name/op/openvswitch/package.nix { withDPDK = true; };
  segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
  xarMinimal = callPackage ../by-name/xa/xar/package.nix { e2fsprogs = null; };
  yarn-berry_4-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
  yarn-berry_3-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
  dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });
  ghdl-mcode = callPackage ../by-name/gh/ghdl/package.nix { backend = "mcode"; };
  ghdl-gcc = callPackage ../by-name/gh/ghdl/package.nix { backend = "gcc"; };
  ghdl-llvm = callPackage ../by-name/gh/ghdl/package.nix {
  gopro-tool = callPackage ../by-name/go/gopro-tool/package.nix {
  openjfx17 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "17"; };
  openjfx25 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "25"; };
  lima-additional-guestagents = callPackage ../by-name/li/lima/additional-guestagents.nix { };
  nextpnrWithGui = libsForQt5.callPackage ../by-name/ne/nextpnr/package.nix {
  uiua-unstable = callPackage ../by-name/ui/uiua/package.nix { uiua_versionType = "unstable"; };
  racket-minimal = callPackage ../by-name/ra/racket/minimal.nix {
  cmakeMinimal = callPackage ../by-name/cm/cmake/package.nix {
  xcbuild = callPackage ../by-name/xc/xcbuild/package.nix {
  asio_1_32_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.32.0"; };
  asio_1_36_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.36.0"; };
  c-aresMinimal = callPackage ../by-name/c-/c-ares/package.nix { withCMake = false; };
  vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
  gamt = callPackage ../by-name/am/amtterm/package.nix { withGamt = true; };
  geoipWithDatabase = makeOverridable (callPackage ../by-name/ge/geoip/package.nix) {
  glfw3-minecraft = callPackage ../by-name/gl/glfw3/package.nix {
  glib = callPackage ../by-name/gl/glib/package.nix (
  libcamera-qcam = callPackage ../by-name/li/libcamera/package.nix { withQcam = true; };
    callPackage ../by-name/nv/nvidia-container-toolkit/packages.nix { }
  nanopbMalloc = callPackage ../by-name/na/nanopb/package.nix { enableMalloc = true; };
  qadwaitadecorations-qt6 = callPackage ../by-name/qa/qadwaitadecorations/package.nix {
  reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
  stlink-gui = callPackage ../by-name/st/stlink/package.nix { withGUI = true; };
  vencord-web-extension = callPackage ../by-name/ve/vencord/package.nix { buildWebExtension = true; };
  apple-sdk_14 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "14"; };
  apple-sdk_15 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "15"; };
  apple-sdk_26 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "26"; };
  hareHook = callPackage ../by-name/ha/hare/hook.nix { };
  rabbitmq-server = callPackage ../by-name/ra/rabbitmq-server/package.nix {
    gstat = callPackage ../by-name/nu/nushell-plugin-gstat/package.nix { };
    formats = callPackage ../by-name/nu/nushell-plugin-formats/package.nix { };
    polars = callPackage ../by-name/nu/nushell-plugin-polars/package.nix { };
    query = callPackage ../by-name/nu/nushell-plugin-query/package.nix { };
    net = callPackage ../by-name/nu/nushell-plugin-net/package.nix { };
    units = callPackage ../by-name/nu/nushell-plugin-units/package.nix { };
    highlight = callPackage ../by-name/nu/nushell-plugin-highlight/package.nix { };
    dbus = callPackage ../by-name/nu/nushell-plugin-dbus/package.nix {
    skim = callPackage ../by-name/nu/nushell-plugin-skim/package.nix { };
    semver = callPackage ../by-name/nu/nushell-plugin-semver/package.nix { };
    hcl = callPackage ../by-name/nu/nushell-plugin-hcl/package.nix { };
      callPackage ../by-name/nu/nushell-plugin-desktop_notifications/package.nix
  noto-fonts-cjk-serif-static = callPackage ../by-name/no/noto-fonts-cjk-serif/package.nix {
  noto-fonts-cjk-sans-static = callPackage ../by-name/no/noto-fonts-cjk-sans/package.nix {
  noto-fonts-lgc-plus = callPackage ../by-name/no/noto-fonts/package.nix {
  xkeyboard-config_custom = callPackage ../by-name/xk/xkeyboard-config/custom.nix { };
  audacity = callPackage ../by-name/au/audacity/package.nix {
  drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { withWayland = true; };
  gImageReader-qt = qt6Packages.callPackage ../by-name/gi/gImageReader/package.nix {
  mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
  mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { };
  ninja_1_11 = callPackage ../by-name/ni/ninja/package.nix { ninjaRelease = "1.11"; };
  ncdu_1 = callPackage ../by-name/nc/ncdu/1.nix { };
    plugins: callPackage ../by-name/pu/puredata/wrapper.nix { inherit plugins; };
  ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
  squeezelite-pulse = callPackage ../by-name/sq/squeezelite/package.nix {
    callPackage ../by-name/vs/vscode-extension-update/vscode-extension-update-script.nix
  anki-utils = callPackage ../by-name/an/anki/addons/anki-utils.nix { };
  ankiAddons = recurseIntoAttrs (callPackage ../by-name/an/anki/addons { });
  crawlTiles = callPackage ../by-name/cr/crawl/package.nix {
  factorio-utils = callPackage ../by-name/fa/factorio/utils.nix { };
  iortcw_sp = callPackage ../by-name/io/iortcw/sp.nix { };
  koboredux-free = callPackage ../by-name/ko/koboredux/package.nix {
  ldmud-full = callPackage ../by-name/ld/ldmud/package.nix {
  mindustry-wayland = callPackage ../by-name/mi/mindustry/package.nix {
  mindustry-server = callPackage ../by-name/mi/mindustry/package.nix {
  blightmud-tts = callPackage ../by-name/bl/blightmud/package.nix { withTTS = true; };
  run-npush = callPackage ../by-name/np/npush/run.nix { };
  rott-shareware = callPackage ../by-name/ro/rott/package.nix {
  inherit (callPackage ../by-name/sc/scummvm/games.nix { })
  sgt-puzzles-mobile = callPackage ../by-name/sg/sgt-puzzles/package.nix {
  rkpd2 = callPackage ../by-name/sh/shattered-pixel-dungeon/rkpd2 { };
  rat-king-adventure = callPackage ../by-name/sh/shattered-pixel-dungeon/rat-king-adventure { };
    callPackage ../by-name/sh/shattered-pixel-dungeon/experienced-pixel-dungeon
    callPackage ../by-name/sh/shattered-pixel-dungeon/summoning-pixel-dungeon
  shorter-pixel-dungeon = callPackage ../by-name/sh/shattered-pixel-dungeon/shorter-pixel-dungeon { };
  tower-pixel-dungeon = callPackage ../by-name/sh/shattered-pixel-dungeon/tower-pixel-dungeon { };
  wesnoth-devel = callPackage ../by-name/we/wesnoth/package.nix { enableDevel = true; };
  gnome-session-ctl = callPackage ../by-name/gn/gnome-session/ctl.nix { };
  lxappearance-gtk2 = callPackage ../by-name/lx/lxappearance/package.nix {
  siesta-mpi = callPackage ../by-name/si/siesta/package.nix { useMpi = true; };
  bitwuzla = callPackage ../by-name/bi/bitwuzla/package.nix {
  cvc5 = callPackage ../by-name/cv/cvc5/package.nix {
  isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
  simulide_0_4_15 = callPackage ../by-name/si/simulide/package.nix { versionNum = "0.4.15"; };
  simulide_1_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.0.0"; };
  simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
  simulide_1_2_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.2.0"; };
  kicadAddons = recurseIntoAttrs (callPackage ../by-name/ki/kicad/addons/package.nix { });
  xyce-parallel = callPackage ../by-name/xy/xyce/package.nix {
  foomatic-db-ppds-withNonfreeDb = callPackage ../by-name/fo/foomatic-db-ppds/package.nix {
  mysql-workbench = callPackage ../by-name/my/mysql-workbench/package.nix (
  yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
  libpostalWithData = callPackage ../by-name/li/libpostal/package.nix {
  gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
```
I assume because most of them should not overwrite the by-name overlay's definition, they are not counted and don't block this.

When building a package on this PR (after rebasing) I see the your list:
```console
       error: The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: audacity, bitwuzla, cvc5, glib, gopro-tool, mysql-workbench, opaline, plausible, rabbitmq-server, xcbuild
```
