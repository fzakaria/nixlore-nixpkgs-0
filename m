From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 22 Jul 2026 05:06:46 +0000
Message-ID: <544393.r4751137967@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#pullrequestreview-4751137967
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @Lunitur , awesome work! I was just looking into spinning up moonshine on my system when I thought to check for any open PR after not finding an existing module in nixpkgs already. So much simpler to use than sunshine, being completely headless with custom resolutions and HDR out of the box. Just used this to derive a working setup locally, and found few things to correct while I was at it. Notably a correction to the licence, and omission of a discovery port.

Below is a summary of notes while I was evaluating this as compared to other approaches in the community:

- https://github.com/whazor/nix-moonshine
- https://github.com/search?q=language%3Anix+%22hgaiser%2Fmoonshine%22&type=code

LLM summary
# Review — nixpkgs #544393 `moonshine: init at 0.12.0`

- PR: https://github.com/NixOS/nixpkgs/pull/544393
- Upstream: https://github.com/hgaiser/moonshine (BSD-2-Clause; v0.12.0)
- Files touched: `pkgs/by-name/mo/moonshine/package.nix`, `nixos/modules/services/networking/moonshine.nix`, `nixos/modules/module-list.nix`, `maintainers/maintainer-list.nix`

> **Draft — working notes for PR comments.** Verdict: a genuinely well-crafted PR. One real bug (license), two should-fixes, a few nits. Nothing architectural.

---

## 🔴 Must-fix

### 1. License is wrong — `gpl3Only` should be `bsd2`
`package.nix:130` declares `license = lib.licenses.gpl3Only;`, but upstream's `LICENSE` is **BSD 2-Clause** ("Copyright (c) 2024, Hans Gaiser"), and `Cargo.toml` sets no `license` field to contradict it.
```nix
license = lib.licenses.bsd2;
```
Corroboration: the community `nix-moonshine` flake independently labels it `bsd2` (correct); three *other* community packages copied `gpl3Only` — this looks like a copy-propagated error the PR inherited.

---

## 🟡 Should-fix

### 2. The undeclared-user assertion can't fire its own message
`moonshine.nix:96-100`:
```nix
assertion =
  config.users.users.${cfg.user}.isNormalUser
  || config.users.users.${cfg.user}.isSystemUser
  || config.users.users.${cfg.user}.uid != null;
message = "services.moonshine.user refers to undeclared user '${cfg.user}'.";
```
For the exact failure it targets — `cfg.user` naming a user that was never declared — `config.users.users.${cfg.user}` doesn't exist, so evaluating `.isNormalUser` throws `attribute '<user>' missing` *before* the friendly `message` is shown. Guard the lookup:
```nix
assertion =
  lib.hasAttr cfg.user config.users.users
  && (let u = config.users.users.${cfg.user};
      in u.isNormalUser || u.isSystemUser || u.uid != null);
```
### 3. mDNS discovery port (UDP 5353) is never opened
Moonshine 0.12 ships an **embedded** mDNS responder (`moonshine-core/src/discovery.rs` — `mdns_sd::ServiceDaemon`, service `_nvstream._tcp.local.`, binds UDP **5353** with `SO_REUSEPORT`; no avahi needed). The module's `firewallInterfaces` opens the stream/web ports but **not 5353**, so Moonlight LAN auto-discovery won't get an answer.

Caveat that softens it: mDNS is multicast and does not traverse Tailscale/WireGuard, so for the VPN use case it's moot (clients add the host by IP). But for a LAN interface it matters. Either open 5353 on `firewallInterfaces` (optionally behind a flag), or document that clients must add the host by IP. (The community `nix-moonshine` module opens 5353.)

---

## 🟢 Nits / worth a comment

- **Default config points at `/usr/bin/steam`.** Upstream `Config::default()` (`moonshine-core/src/config.rs`) hardcodes a Steam application *and* a Steam scanner at `/usr/bin/steam`. Because `Config` is `#[serde(default)]`, `settings = { }` generates an empty TOML that deserializes back into those Arch paths — an out-of-the-box NixOS user gets a broken "Steam" tile (community reports HTTP 503 on launch). Can't be fixed in the package; steer users in the `settings` example / docs to set `application` with a Nix path. *(Note: the field-level `#[serde(default)]` on `application_scanners` means an explicitly-set `application` with no `application_scanner` does NOT reintroduce the broken scanner — only a fully-empty `settings` does.)*
- **State location.** TLS `cert.pem`/`key.pem` live in `~/.config/moonshine/`; paired-client state in `~/.local/share/moonshine/state.toml`. Correct for the "run as a lingering user" design, but non-obvious for a *system* service — one sentence in the option docs would help.
- **`cargoTestFlags = [ "--workspace" ]`** runs the full suite at build. Confirm it's hermetic (no Vulkan/uinput/network), or scope the tests.

---

## 🟡 Upstream UX bug — "Enter PIN" notification is a no-op on a headless host

Reproduced on pox (Plasma 6, Moonshine as a system service): clicking the "Enter PIN" action on the pairing notification does nothing and logs nothing.

Root cause — `moonshine-core/src/webserver/pairing.rs:189-193`:
```rust
.wait_for_action(|action| {
    if action != "__closed" {
        let _ = open::that(pin_url);   // error discarded
    }
});
```
`open::that` shells out to `xdg-open`/`gio`/`kde-open`. In the systemd-service context none are on PATH; and even the system copies fail from a session-less service: `xdg-open`'s KDE branch calls `kfmclient` (absent on Plasma 6) and returns 0 while doing nothing, and `kde-open` **SIGABRTs** without a session. The error is swallowed (`let _ =`), so the click is a silent no-op. The D-Bus notification + action delivery works fine — only the URL-open step is broken.

This bites *specifically* because the module's whole purpose is a headless system service with no desktop session — exactly where `open::that` can't work.

- **Upstream:** at minimum log the `open::that` error; better, provide a headless-friendly pairing UX. The `/pin` page already works standalone — the notification is just a shortcut.
- **Module / docs:** pair by visiting `http://<host>:47989/pin` (or `curl` `/submit-pin`). Adding `xdg-utils` to the service PATH does **not** fix it on Plasma 6.

---

## Reviewer's-choice (not a bug)

- **`cargoHash` (FOD vendor) vs `cargoLock` + `outputHashes`.** The PR vendors its several git deps (smithay fork, pixelforge, inputtino, ash) under a single `cargoHash`. That works (verified: builds clean), but some reviewers prefer `cargoLock.outputHashes` for per-git-dep auditability. Expect the question.

---

## ✓ Verified correct (things reviewers often get wrong here)

- **Version pin:** rev `61530ff…bb68c` == the `v0.12.0` tag exactly (HEAD is 4 commits ahead; pinning the tag is right). `Cargo.toml` = `0.12.0`.
- **Ports:** opened TCP 47984/47989/48010, UDP 47998/47999/48000/48002/48010 match the source-bound ports (webserver 47989/47984, video 47998, control 47999, audio 48000, RTSP 48010) — the canonical Moonlight set.
- **`linger = true` on a *system* service** is correct, not redundant: moonshine spawns app sessions via `systemd-run --user`, which needs the user's systemd instance + `XDG_RUNTIME_DIR` alive without a login (`start-moonshine.sh` confirms).
- **Device access without `uaccess`:** a lingering background user has no seat, so the udev `uaccess` ACL wouldn't apply — but `SupplementaryGroups=[input]` + the udev `GROUP="input" MODE="0660"` rule + `DeviceAllow` + `boot.kernelModules=[uinput uhid]` cover it.
- **WSI implicit layer via `hardware.graphics.extraPackages`** is the idiomatic way to expose a Vulkan implicit layer system-wide, and it's safe-by-default (gated behind `enable_environment: ENABLE_MOONSHINE_WSI=1`). The `postFixup` `patchelf --set-rpath [wayland]` on the `.so` is *necessary* (libwayland-client is `dlopen`'d inside game processes) and the PR has it — `nix-moonshine` does not.
- **`runScript`** faithfully ports upstream `start-moonshine.sh` (XDG_RUNTIME_DIR + DBUS_SESSION_BUS_ADDRESS fallbacks).
- **Secure-by-default firewall** (`firewallInterfaces = []` → nothing opened; example uses `tailscale0`/`wg0`) honors upstream's "not for public networks, use a VPN" warning. This interface-scoping is stricter/nicer than every community config surveyed.
- Maintainer entry and alphabetical `module-list.nix` placement are correct.

---

## Appendix — evidence

### Config schema (`moonshine-core/src/config.rs`, `#[serde(default)]`)
| Key | Default |
|---|---|
| `name` | `"Moonshine"` |
| `address` | `"0.0.0.0"` (`::` for dual-stack) |
| `[webserver]` | `port=47989`, `port_https=47984`, `enable_pairing=true`, `certificate="$HOME/.config/moonshine/cert.pem"`, `private_key=".../key.pem"` |
| `[stream]` | `port=48010` (RTSP), `timeout=60`; `video.port=47998`, `control.port=47999`, `audio.port=48000` |
| `[[application]]` | one default Steam entry at `/usr/bin/steam` |
| `[[application_scanner]]` | one default Steam scanner at `/usr/bin/steam` |
| `[compositor]` | `gpu=None` (auto-scan `/dev/dri`, prefers NVIDIA>AMD>Intel), `hdr=true`, `keyboard.layout="us"` |

GPU selection knobs: `compositor.gpu` (config) or `MOONSHINE_RENDER_NODE` (env), else auto-scan.

### Runtime facts
- Needs systemd, `XDG_RUNTIME_DIR`, D-Bus session bus; spawns XWayland + a private PulseAudio server per session; touches `/dev/uinput`, `/dev/uhid`, `/dev/dri/renderD*`, `/dev/nvidia*`.
- Listens: TCP 47989/47984/48010, UDP 47998/47999/48000, **UDP 5353 mDNS**.

### Build facts
- `shaderc` is **not** in `Cargo.lock` (pulled in by the `pixelforge` git dep's build) — must be supplied as a build input (the PR does, via `SHADERC_LIB_DIR`/`SHADERC_INCLUDE_DIR`).
- `inputtino-sys` cmake-builds vendored C++ from repo-root `../../../`; the PR repoints it at a pinned `games-on-whales/inputtino` checkout in `postPatch` and strips `rustc-link-lib=c++`.
- Git deps needing vendoring: `ash`, `pixelforge` (0.6.0), `smithay` (fork `master-moonshine`), `inputtino`/`inputtino-sys` — all covered by the single `cargoHash`.

### Local build confirmation (our vendored copy, `bsd2`)
Built clean against our nixpkgs → `moonshine` + `moonshine-bench`, WSI `.so` (RUNPATH → wayland), rewritten Vulkan manifest, and `60-moonshine.rules` all installed. `meta.license.spdxId = BSD-2-Clause`.

Related:

 - https://github.com/hgaiser/moonshine/issues/127

 My local config used for testing:

 ```nix
 
        # Headless game streaming for Moonlight clients (replaces Sunshine).
        # Pairing: connect with Moonlight, then open http://localhost:47989/pin
        services.moonshine = {
          enable = true;
          user = "ruffsl";
          # Stream over the tailnet (cross-country) and the wired home LAN (eno2).
          firewallInterfaces = [
            "tailscale0"
            "eno2"
          ];
          openDiscoveryPort = true; # UDP 5353 mDNS for Moonlight LAN auto-discovery
          # Steam comes from nixos.gaming; expose it on the service PATH too.
          extraPackages = [ config.programs.steam.package ];
          settings = {
            name = "desktop";
            application = [
              {
                title = "Steam Big Picture";
                command = [
                  (lib.getExe config.programs.steam.package)
                  "steam://open/bigpicture"
                ];
              }
            ];
            # Auto-expose installed Steam games as individual tiles.
            application_scanner = [
              {
                type = "steam";
                library = "$HOME/.local/share/Steam";
                command = [
                  (lib.getExe config.programs.steam.package)
                  "-bigpicture"
                  "steam://rungameid/{game_id}"
                ];
              }
            ];
          };
        };
 ```
 ```nix
 # Moonshine — headless game-streaming server for Moonlight clients.
#
# This provides `flake.modules.nixos.moonshine`, a feature module that DECLARES
# and implements `services.moonshine`. It is a vendored variant of nixpkgs
# PR #544393 (https://github.com/NixOS/nixpkgs/pull/544393), which is not yet in
# our nixpkgs pin. Hosts enable/configure it via `services.moonshine.*` (see
# modules/hosts/pox/configuration.nix). The package lives in pkgs/moonshine.
#
# Local deltas vs the PR's module (each marked "LOCAL" below):
#   1. `openDiscoveryPort` — optionally also open UDP 5353 (Moonshine 0.12 ships
#      an embedded mDNS responder) on `firewallInterfaces`, so Moonlight LAN
#      auto-discovery works. Harmless over VPN (multicast does not cross
#      Tailscale/WireGuard); needed on a LAN NIC.
#   2. SupplementaryGroups adds `render`/`video` beside `input` for GPU access
#      robustness (DeviceAllow already grants the nodes; this is belt-and-braces
#      and matches community modules).
#   3. The undeclared-user assertion guards the attribute lookup first, so its
#      friendly message actually fires instead of a raw "attribute missing".
#
# When the PR merges into our nixpkgs, delete the option/config below (keep the
# file's `flake.modules.nixos.moonshine` only if you still want a feature alias);
# hosts' `services.moonshine` blocks keep working against the upstream module.
{
  inputs,
  config,
  lib,
  ...
}:
{
  flake.modules.nixos.moonshine =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.services.moonshine;
      tomlFormat = pkgs.formats.toml { };
      configFile = tomlFormat.generate "moonshine-config.toml" cfg.settings;

      runScript = pkgs.writeShellScriptBin "moonshine-server" ''
        export XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(${lib.getExe' pkgs.coreutils "id"} -u)}"
        export DBUS_SESSION_BUS_ADDRESS="''${DBUS_SESSION_BUS_ADDRESS:-unix:path=$XDG_RUNTIME_DIR/bus}"
        exec ${lib.getExe cfg.package} ${configFile} "$@"
      '';
    in
    {
      options.services.moonshine = {
        enable = lib.mkEnableOption "Moonshine, a headless game streaming server for Moonlight clients";

        package = lib.mkPackageOption pkgs "moonshine" { };

        user = lib.mkOption {
          type = lib.types.str;
          example = "alice";
          description = ''
            User under which to run Moonshine. The user must be declared separately
            in {option}`users.users`. Lingering is enabled automatically so the
            server can run without an active login session.
          '';
        };

        settings = lib.mkOption {
          type = tomlFormat.type;
          default = { };
          example = lib.literalExpression ''
            {
              name = "my-desktop";
              address = "0.0.0.0";
              application = [
                {
                  title = "Steam";
                  command = [ "steam" "steam://open/bigpicture" ];
                }
              ];
            }
          '';
          description = ''
            Moonshine configuration, generated as a TOML file in the Nix store.
            See <https://github.com/hgaiser/moonshine/blob/main/moonshine-core/src/config.rs>
            for the available settings.

            Note: the config file is read-only in the store, but Moonshine writes
            its TLS cert/key and paired-client state under the run user's home
            (`~/.config/moonshine/` and `~/.local/share/moonshine/state.toml`).
          '';
        };

        extraPackages = lib.mkOption {
          type = lib.types.listOf lib.types.package;
          default = [ ];
          example = lib.literalExpression "[ pkgs.steam ]";
          description = ''
            Packages added to the service's {env}`PATH` for applications launched
            by Moonshine.
          '';
        };

        environment = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = { };
          example = {
            MESA_VK_DEVICE_SELECT = "10de:25a2!";
          };
          description = ''
            Environment variables set for Moonshine and inherited by launched
            applications.
          '';
        };

        firewallInterfaces = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          example = [
            "tailscale0"
            "wg0"
          ];
          description = ''
            Network interfaces on which to open the Moonlight/GameStream ports.
            The ports are not opened when this list is empty.
          '';
        };

        # LOCAL (1): not present in the PR.
        openDiscoveryPort = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = ''
            Also open the mDNS discovery port (UDP 5353) on
            {option}`services.moonshine.firewallInterfaces` so Moonlight can
            auto-discover this host. Moonshine 0.12 ships an embedded mDNS
            responder. Multicast does not traverse Tailscale/WireGuard, so this
            only helps on LAN interfaces; over a VPN, clients connect by IP.
          '';
        };
      };

      config = lib.mkIf cfg.enable {
        assertions = [
          {
            # LOCAL (3): guard the lookup so the message fires for an undeclared
            # user instead of a raw "attribute '<user>' missing" eval error.
            assertion =
              lib.hasAttr cfg.user config.users.users
              && (
                let
                  u = config.users.users.${cfg.user};
                in
                u.isNormalUser || u.isSystemUser || u.uid != null
              );
            message = "services.moonshine.user refers to undeclared user '${cfg.user}'.";
          }
        ];

        environment.systemPackages = [
          cfg.package
          runScript
        ];

        services.udev.packages = [ cfg.package ];
        boot.kernelModules = [
          "uinput"
          "uhid"
        ];

        # Make the implicit WSI Vulkan layer available to launched applications.
        hardware.graphics.enable = lib.mkDefault true;
        hardware.graphics.extraPackages = [ cfg.package ];

        networking.firewall.interfaces = lib.genAttrs cfg.firewallInterfaces (_: {
          allowedTCPPorts = [
            47984
            47989
            48010
          ];
          allowedUDPPorts = [
            47998
            47999
            48000
            48002
            48010
          ]
          # LOCAL (1): mDNS discovery.
          ++ lib.optional cfg.openDiscoveryPort 5353;
        });

        users.users.${cfg.user}.linger = true;

        systemd.services.moonshine = {
          description = "Moonshine game streaming server";
          wantedBy = [ "multi-user.target" ];
          after = [ "network.target" ];
          path = cfg.extraPackages;
          environment = {
            MOONSHINE_LOG = "moonshine=info";
          }
          // cfg.environment;
          serviceConfig = {
            User = cfg.user;
            # LOCAL (2): render/video beside input.
            SupplementaryGroups = [
              "input"
              "render"
              "video"
            ];
            ExecStart = lib.getExe runScript;
            Restart = "on-failure";
            RestartSec = 5;
            DeviceAllow = [
              "/dev/uinput rw"
              "/dev/uhid rw"
              "char-drm rw"
              "char-nvidia rw"
              "char-nvidia-uvm rw"
            ];
          };
        };
      };
    };
}
 ```
```nix
# Moonshine — headless game-streaming server for Moonlight clients.
#
# Vendored from nixpkgs PR #544393 (https://github.com/NixOS/nixpkgs/pull/544393),
# "moonshine: init at 0.12.0", pending merge into our nixpkgs pin. Kept verbatim
# except:
#   * license corrected gpl3Only -> bsd2 (upstream LICENSE is BSD 2-Clause,
#     "Copyright (c) 2024, Hans Gaiser"; the PR mislabels it, as do several
#     community packages).
#   * maintainers blanked (the PR's `lib.maintainers.lunitur` entry does not
#     exist in our nixpkgs, so referencing it would fail evaluation).
# Drop this directory once the PR lands and `pkgs.moonshine` comes from nixpkgs.
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  cmake,
  makeWrapper,
  patchelf,
  libevdev,
  libpulseaudio,
  libxkbcommon,
  libgbm,
  libglvnd,
  opus,
  wayland,
  vulkan-headers,
  vulkan-loader,
  shaderc,
  xwayland,
}:

let
  # inputtino-sys builds its C++ library from source via cmake. Its build.rs
  # points cmake at "../../../" (the repo root), but cargo only vendors the
  # crate's own directory, so that path is missing at build time. Provide the
  # full inputtino checkout and repoint cmake at it below.
  inputtinoSrc = fetchFromGitHub {
    owner = "games-on-whales";
    repo = "inputtino";
    rev = "f4ce2b0df536ef309e9ff318f75b460f7097d7c1";
    hash = "sha256-mAAXbIK7aNSLyN7OZX9YeesMvT6OZmT9uAx0md6pyRM=";
  };
in
rustPlatform.buildRustPackage {
  pname = "moonshine";
  version = "0.12.0";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "hgaiser";
    repo = "moonshine";
    rev = "61530ff2b7ce32a4b012c7df30b8f647095bb68c";
    hash = "sha256-3TpMNNCNwVYZQjQ9hGKUB5YXHWuXeq4NimFCrJLLhZg=";
  };

  cargoHash = "sha256-H5ZsDQPGi+PGma/S7Dvcwv9FyZX2elGjgb4do2/Omts=";

  nativeBuildInputs = [
    pkg-config
    cmake
    makeWrapper
    patchelf
    rustPlatform.bindgenHook # LIBCLANG_PATH for inputtino-sys bindgen
  ];

  buildInputs = [
    libevdev
    libpulseaudio
    libxkbcommon
    libgbm
    opus
    wayland
    vulkan-headers
    vulkan-loader
    shaderc
  ];

  cargoBuildFlags = [ "--workspace" ];

  # shaderc-sys: link against the prebuilt nixpkgs shaderc instead of
  # rebuilding it from source during the cargo build.
  SHADERC_LIB_DIR = "${shaderc.lib}/lib";
  SHADERC_INCLUDE_DIR = "${shaderc.dev}/include";

  dontUseCmakeConfigure = true;

  postPatch = ''
    inputtinoBuildRs=$(find "$cargoDepsCopy" -path '*/inputtino-sys-0.1.0/build.rs' -print -quit)
    substituteInPlace "$inputtinoBuildRs" \
      --replace-fail 'PathBuf::from("../../../")' 'PathBuf::from("${inputtinoSrc}")' \
      --replace-fail 'println!("cargo:rustc-link-lib=c++");' ""
  '';

  cargoTestFlags = [ "--workspace" ];

  postInstall = ''
    # These are dlopen'd at runtime (vulkan-loader by the encoder, libEGL/gbm by
    # smithay's EGL backend, wayland/xkbcommon by the compositor), so they must
    # be on the library path rather than linked. The actual GL/Vulkan driver is
    # still resolved via /run/opengl-driver at runtime.
    wrapProgram $out/bin/moonshine \
      --prefix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath [
          vulkan-loader
          libglvnd
          libgbm
          wayland
          libxkbcommon
        ]
      }" \
      --prefix PATH : "${lib.makeBinPath [ xwayland ]}"

    # moonshine-wsi is a cdylib Vulkan implicit layer that is injected into the
    # games moonshine launches (activated via ENABLE_MOONSHINE_WSI=1). cargo
    # builds it but the install hook drops it in $out/lib; move it under a
    # dedicated dir and ship a manifest whose library_path points at that copy.
    # rpath is set in postFixup (see below).
    rm -f "$out/lib/libmoonshine_wsi.so"
    wsi=$(find target -name 'libmoonshine_wsi.so' -print -quit)
    install -Dm755 "$wsi" "$out/lib/moonshine/vulkan-layers/libmoonshine_wsi.so"

    install -Dm644 dist/VkLayer_moonshine_wsi.json \
      "$out/share/vulkan/implicit_layer.d/VkLayer_moonshine_wsi.json"
    substituteInPlace "$out/share/vulkan/implicit_layer.d/VkLayer_moonshine_wsi.json" \
      --replace-fail /usr/lib/moonshine/vulkan-layers/libmoonshine_wsi.so \
        "$out/lib/moonshine/vulkan-layers/libmoonshine_wsi.so"

    install -Dm644 dist/60-moonshine.rules "$out/lib/udev/rules.d/60-moonshine.rules"
  '';

  postFixup = ''
    patchelf --set-rpath "${lib.makeLibraryPath [ wayland ]}" \
      "$out/lib/moonshine/vulkan-layers/libmoonshine_wsi.so"
  '';

  meta = {
    description = "Headless game streaming server for Moonlight clients";
    homepage = "https://github.com/hgaiser/moonshine";
    license = lib.licenses.bsd2;
    platforms = [ "x86_64-linux" ];
    mainProgram = "moonshine";
    maintainers = [ ];
  };
}

```
