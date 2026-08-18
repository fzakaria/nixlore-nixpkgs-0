From: "ThiagoHaeitmann" <ThiagoHaeitmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic-comp: fails to import textures across render nodes on hybrid Intel/NVIDIA graphics
Date: Tue, 18 Aug 2026 22:23:15 +0000
Message-ID: <554091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554091
X-GitHub-Login: ThiagoHaeitmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`cosmic-comp` 1.5.0 on NixOS repeatedly fails to import/render textures
on a hybrid Intel/NVIDIA laptop.

The system has an Intel Raptor Lake iGPU and an NVIDIA GeForce RTX 4050
Laptop GPU.

DRM topology:

- Intel iGPU: `card1`, `renderD128`
- NVIDIA GPU: `card0`, `renderD129`
- Internal eDP display is driven by Intel
- External HDMI is driven by NVIDIA

During the affected COSMIC session, `cosmic-comp` and
`cosmic-workspaces` hold `renderD129` (NVIDIA), while several COSMIC
clients and XWayland hold `renderD128` (Intel), including
`cosmic-panel`, `cosmic-app-library`, `xdg-desktop-portal-cosmic`,
XWayland and other applications.

`cosmic-comp` repeatedly logs:

    Failed to render texture ..., import for wrong devices
    DrmNode { dev: 57984, ty: Render }?
    MultiTextureInternal {
        textures: {},
        format: Some(DrmFourcc(AR24)),
        buffer_format: DrmFormat {
            code: DrmFourcc(AR24),
            modifier: Unrecognized(72057594037927944)
        }
    }

The error occurs with buffers of multiple sizes, including small UI
surfaces and full-screen-sized buffers such as 2560x1440.

The compositor remains running, but the errors recur throughout the
session.

This appears related to existing upstream cosmic-comp reports involving
the same `import for wrong devices` rendering path.

### Steps to reproduce

COSMIC packages are overlaid from nixpkgs-unstable.

1. Boot NixOS with COSMIC 1.5.0 on a hybrid Intel/NVIDIA laptop, with flake.

2. Start a normal COSMIC Wayland session.

3. Verify the DRM topology:

       ls -l /dev/dri/by-path

   On the affected system:

       Intel  -> renderD128
       NVIDIA -> renderD129

4. Verify which processes have each render node open:

       sudo fuser -v /dev/dri/renderD128 /dev/dri/renderD129

   On the affected system, `cosmic-comp` uses the NVIDIA render node
   while several COSMIC clients use the Intel render node.

5. Use the desktop normally, opening and interacting with applications,
   panels, popups and windows.

6. Inspect the compositor journal:

       journalctl --user -b --no-pager | grep -F 'import for wrong devices'

7. Repeated `Failed to render texture ... import for wrong devices`
   messages appear during the session.

There is currently no single isolated action known to trigger the bug
reliably; it occurs repeatedly during normal desktop use.

thiago@nixos-cosmic ~> sudo cat /etc/nixos/flake.nix
{
  description = "Cosmix";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    usbguard-tui = {
      url = "github:anotherhadi/usbguard-tui";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, nix-cachyos-kernel, lanzaboote, ... }@inputs:

    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;

      unstable = import inputs.nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

      cosmic-latest = final: prev:
        let
          cosmicNames =
            builtins.filter
              (name:
                lib.hasPrefix "cosmic-" name
              )
              (builtins.attrNames unstable);

          cosmicPackages =
            builtins.listToAttrs
              (map
                (name: {
                  inherit name;
                  value = builtins.getAttr name unstable;
                })
                cosmicNames);
        in
          cosmicPackages

          // {
            xdg-desktop-portal-cosmic = unstable.xdg-desktop-portal-cosmic;
            system76-scheduler = unstable.system76-scheduler;
          }

          // lib.optionalAttrs
            (
              builtins.hasAttr "cosmic-app-library" unstable
            )
            {
              cosmic-applibrary = unstable.cosmic-app-library;
            };

      cosmic-files-pixmap-fix = final: prev: {
        cosmic-files = prev.cosmic-files.overrideAttrs (old: {
          preBuild = (old.preBuild or "") + ''
            echo "[COSMIX] Aplicando fix iced_tiny_skia no cosmic-files..."

            renderer="$(
              find "$NIX_BUILD_TOP" \
                -type f \
                -path '*/iced_tiny_skia-0.14.0/src/window/compositor.rs' \
                -print -quit
            )"

            if [ -z "$renderer" ]; then
              echo "[COSMIX] ERRO: iced_tiny_skia compositor.rs não encontrado"
              exit 1
            fi

            echo "[COSMIX] Renderer encontrado: $renderer"

            chmod u+w "$renderer"

            if grep -Fq '.expect("Create pixel map");' "$renderer"; then

              substituteInPlace "$renderer" \
                --replace-fail \
                '.expect("Create pixel map");' \
                '.ok_or(compositor::SurfaceError::Lost)?;'

              echo "[COSMIX] Fix iced_tiny_skia aplicado."

            elif grep -Fq \
              '.ok_or(compositor::SurfaceError::Lost)?;' \
              "$renderer"
            then

              echo "[COSMIX] Fix iced_tiny_skia já aplicado; continuando."

            else

              echo "[COSMIX] ERRO: nem código original nem código corrigido encontrado."
              exit 1

            fi
          '';
        });
      };

      cosmic-comp-drm-lease-fix = final: prev: {
        cosmic-comp = prev.cosmic-comp.overrideAttrs (old: {
          preBuild = (old.preBuild or "") + ''
            echo "[COSMIX] Aplicando fix DRM lease EPERM no Smithay..."

            lease="$(
              find "$NIX_BUILD_TOP" \
              -type f \
              -path '*/smithay-*/src/wayland/drm_lease/mod.rs' \
              -print -quit
            )"

            if [ -z "$lease" ]; then
              echo "[COSMIX] ERRO: drm_lease/mod.rs do Smithay não encontrado"
              exit 1
            fi

            echo "[COSMIX] Smithay encontrado: $lease"

            chmod u+w "$lease"

            old_code='Err(e) if e.kind() == io::ErrorKind::InvalidInput => {}'
            new_code='Err(e) if e.kind() == io::ErrorKind::InvalidInput || e.kind() == io::ErrorKind::PermissionDenied => {}'

            if grep -Fq "$old_code" "$lease"; then

              substituteInPlace "$lease" \
                --replace-fail \
                "$old_code" \
                "$new_code"

              echo "[COSMIX] Fix DRM lease EPERM aplicado."

            elif grep -Fq "$new_code" "$lease"; then

              echo "[COSMIX] Fix DRM lease EPERM já presente; continuando."

            else

              echo "[COSMIX] ERRO: código esperado do Smithay não encontrado."
              exit 1

            fi
          '';
        });
      };

    in {

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit inputs;
        };

        modules = [
          lanzaboote.nixosModules.lanzaboote

          ({ ... }: {
            nixpkgs = {
              config.allowUnfree = true;
               overlays = [
                cosmic-latest
                cosmic-files-pixmap-fix
                cosmic-comp-drm-lease-fix
                nix-cachyos-kernel.overlays.pinned
              ];
            };
          })

          ./configuration.nix
        ];
      };
    };
}
thiago@nixos-cosmic ~>

### Expected behaviour

Buffers created by clients using one DRM render node should be handled
correctly when the compositor is rendering on another GPU.

`cosmic-comp` should either import the buffer successfully, use an
appropriate cross-GPU copy/import path, or otherwise handle the
incompatible buffer without repeatedly producing texture rendering
failures.

### Screenshots

_No response_

### Relevant log output
```console
thiago@nixos-cosmic ~> echo "=== NIXOS ==="
                       nixos-version

                       echo
                       echo "=== COSMIC-COMP PACKAGE ==="
                       nix eval --raw \
                             /etc/nixos#nixosConfigurations.nixos.pkgs.cosmic-comp.version

                       echo
                       echo "=== GPU ==="
                       lspci -nnk | grep -A3 -E 'VGA|3D|Display'

                       echo
                       echo "=== DRM ==="
                       ls -l /dev/dri/by-path
                       ls -l /dev/dri/renderD*

                       echo
                       echo "=== PROCESSOS POR RENDER NODE ==="
                       sudo fuser -v \
                             /dev/dri/renderD128 \
                             /dev/dri/renderD129 2>&1

                       echo
                       echo "=== WRONG DEVICES ==="
                       journalctl --user -b \
                             --no-pager \
                             | grep -F 'import for wrong devices' \
                             | tail -50
=== NIXOS ===
26.05.20260818.c69ae8f (Yarara)

=== COSMIC-COMP PACKAGE ===
warning: Git tree '/etc/nixos' is dirty
1.5.0
=== GPU ===
0000:00:02.0 VGA compatible controller [0300]: Intel Corporation Raptor Lake-P [UHD Graphics] [8086:a7a8] (rev 04)
	Subsystem: Acer Incorporated [ALI] Device [1025:171e]
	Kernel driver in use: i915
	Kernel modules: i915, xe
--
0000:01:00.0 VGA compatible controller [0300]: NVIDIA Corporation AD107M [GeForce RTX 4050 Max-Q / Mobile] [10de:28a1] (rev a1)
	Subsystem: Acer Incorporated [ALI] Device [1025:171e]
	Kernel driver in use: nvidia
	Kernel modules: nvidiafb, nouveau, nvidia_drm, nvidia

=== DRM ===
total 0
lrwxrwxrwx 1 root root  8 ago 18 15:53 pci-0000:00:02.0-card -> ../card1
lrwxrwxrwx 1 root root 13 ago 18 15:53 pci-0000:00:02.0-render -> ../renderD128
lrwxrwxrwx 1 root root  8 ago 18 15:53 pci-0000:01:00.0-card -> ../card0
lrwxrwxrwx 1 root root 13 ago 18 15:53 pci-0000:01:00.0-render -> ../renderD129
crw-rw-rw- 1 root render 226, 128 ago 18 15:53 /dev/dri/renderD128
crw-rw-rw- 1 root render 226, 129 ago 18 15:53 /dev/dri/renderD129

=== PROCESSOS POR RENDER NODE ===
[sudo] senha para thiago:
                     USUÁRIO     PID ACESSO COMANDO
/dev/dri/renderD128: thiago     9246 F.... Xwayland
                     thiago     9428 F.... .cosmic-app-lib
                     thiago     9813 F.... .xdg-desktop-po
                     thiago     9904 F.... teams-for-linux
                     thiago    13300 F.... teams-for-linux
                     thiago    13371 F.... teams-for-linux
                     thiago    19113 F.... .cosmic-term-wr
                     thiago    19541 F.... firefox
                     thiago    44482 F.... .zen-wrapped
                     thiago    84924 F.... .cosmic-panel-w
                     thiago    89674 F.... spotify
                     thiago    89711 F.... spotify
/dev/dri/renderD129: thiago     8749 F.... .cosmic-comp-wr
                     thiago     9439 F.... .cosmic-workspa

=== WRONG DEVICES ===
ago 18 18:00:58 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa08a030, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 90, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:00:58 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa1e7150, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 163, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:00:59 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9f9eec0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 73, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:01:05 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9ed4030, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 2560, h: 1440 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:01:07 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9864b70, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 78, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:05:31 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa0b3ce0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 163, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:05:33 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa062440, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 78, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:07:04 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9cd3370, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 78, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:08:20 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9d515c0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 105, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:09:56 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9ea55e0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 1024, h: 768 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:09:57 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa1ac910, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 69, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:10:00 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f985a060, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 123, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:11:52 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f98add40, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 2560, h: 1440 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:13:10 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9830e20, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 2560, h: 1440 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:14:01 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9afa6f0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 57, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:14:05 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa0a9040, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 73, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:14:06 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa1b0950, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:14:44 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f98aeb10, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 90, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:14:44 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa16a7c0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:24:58 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f99da790, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:28:10 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9bf6f80, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:36:10 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9ae7620, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 123, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:39:04 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9bf6f80, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:40:32 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f988c2a0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 53, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:41:32 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9853310, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:41:36 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa072c20, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 360, h: 401 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:42:08 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x7f0549168eb0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 113, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:47:02 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa1a5d60, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:47:08 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9ae7620, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:50:31 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa05a020, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:52:43 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9751f70, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 90, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:52:44 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa127740, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:57:31 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa1e0cb0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 18:59:20 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x7f054919ddb0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 65, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:00:47 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9fa0880, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 1, h: 1 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:00:49 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9d8afc0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:01:28 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9fca3b0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:03:26 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa1739a0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:04:24 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9eaa4f0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 73, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:04:26 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f99ded10, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 90, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:04:26 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa0ae370, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 163, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:04:27 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9fcfd90, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:05:28 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9ae34b0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 1, h: 1 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:07:07 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9fa03a0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:07:17 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f986baf0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 90, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:09:46 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa062780, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 65, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:10:08 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa06b7c0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 90, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:11:07 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9fcfd90, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 90, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:12:04 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7f9d524c0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 73, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
ago 18 19:12:06 nixos-cosmic cosmic-comp[8749]: Failed to render texture 0x5dd7fa1279e0, import for wrong devices DrmNode { dev: 57984, ty: Render }? MultiTextureInternal { textures: {}, size: Size<smithay::utils::geometry::Buffer> { w: 122, h: 28 }, format: Some(DrmFourcc(AR24)), buffer_format: DrmFormat { code: DrmFourcc(AR24), modifier: Unrecognized(72057594037927944) } }
```
### Additional context

DRM node usage:

/dev/dri/renderD128 (Intel):
  Xwayland
  cosmic-app-library
  xdg-desktop-portal-cosmic
  cosmic-panel
  cosmic-term
  Firefox
  ...

/dev/dri/renderD129 (NVIDIA):
  cosmic-comp
  cosmic-workspaces

This appears to be related to an upstream `cosmic-comp` / Smithay
buffer-import issue rather than an obvious NixOS configuration error.

A related upstream report exists in `pop-os/cosmic-comp#2658`, which
shows the same general `Failed to render texture ... import for wrong
devices` failure path even on a single-GPU Intel system.

The purpose of this Nixpkgs report is to:

- document that the issue is reproducible with the NixOS COSMIC package;
- determine whether any Nixpkgs-specific packaging/configuration aspect
  contributes to it;
- track an upstream fix and potentially backport it when an appropriate
  fix becomes available.

I can provide a complete journal or test patched `cosmic-comp` builds
on NixOS if needed.

### System metadata

thiago@nixos-cosmic ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-cachyos-lto, Cosmix, 26.05 (Yarara), 26.05.20260818.c69ae8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/3rv7ca7v7i9vabxm1rlb5hyqcha2p42j-source`

thiago@nixos-cosmic ~>

### Notify maintainers

@alyssais @nyabinary @HeitorAugustoLN @Pandapip1 @a-kenji @ahoneybun @drakon64 @michaelBelsanti @thefossguy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554091
