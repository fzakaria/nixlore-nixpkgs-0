From: "beeelias" <beeelias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] cadence-allegro-free: init at 25.1
Date: Fri, 22 May 2026 00:45:53 +0000
Message-ID: <522856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522856
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds `cadence-allegro-free` — Wine wrapper scripts for the Cadence Allegro X Free PCB Viewer on Linux
- Provides 5 commands: `allegro-install`, `allegro-run`, `allegro-exec`, `allegro-winetricks`, `allegro-winecfg`
- Uses `wineWowPackages.full` and `winetricks` to manage a dedicated Wine prefix at `~/.local/share/cadence-allegro`
- x86_64-linux only (Wine requirement)

## How it works

The Allegro Free Viewer is proprietary and requires downloading the installer from Cadence's website (free registration). This package provides the infrastructure to run it under Wine:

1. User downloads the installer `.exe` from https://www.cadence.com/en_US/home/tools/pcb-design-and-analysis/allegro-downloads-start.html
2. `allegro-install <installer.exe>` — sets up Wine prefix with required dependencies (corefonts, vcrun2019, dotnet48) and runs the installer
3. `allegro-run` — auto-discovers and launches the viewer from the Wine prefix

This follows the same pattern as other proprietary packages in nixpkgs that require user-provided installers.

## Things done

- [x] Built on x86_64-linux
- [x] Tested full install + launch workflow
- [x] `meta.mainProgram` set to `allegro-run`
- [x] `meta.sourceProvenance` set to `binaryNativeCode`
- [x] `meta.license` set to `unfree`
- [x] `strictDeps` and `__structuredAttrs` enabled

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522856
base-commit: 54c40b68e43676e43ac6c16e3966cf2957a38da9
