From: "AprilNEA" <AprilNEA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openlogi: init at 0.4.1
Date: Wed, 03 Jun 2026 15:57:48 +0000
Message-ID: <527640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527640
X-GitHub-Login: AprilNEA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `openlogi` — a native, local-first alternative to Logitech Options+ for Logitech HID++ peripherals (remap buttons, DPI, SmartShift). No account, no telemetry.

Upstream: https://github.com/AprilNEA/OpenLogi

A gpui GUI app packaged as an `.app`, following nixpkgs' `zed-editor` for the gpui specifics:
- `gpui_platform/runtime_shaders` on darwin (the proprietary Metal shader compiler isn't available in the sandbox);
- one `cargoHash` vendors the zed / wgpu / font-kit git forks gpui pulls in;
- drops the repo's `.cargo/config.toml` (it forces `linker = /usr/bin/cc` + an Xcode `DEVELOPER_DIR`) and re-links `gpui-component-assets` so its `IconName` proc-macro finds the lucide SVGs.

darwin-only for now (the upstream Linux port is WIP).

###### Things done
- Built on **aarch64-darwin** (`nix-build -A openlogi`) — produces a working `OpenLogi.app`.
- nixfmt-rfc-style clean.
- Added myself (`aprilnea`) to `maintainers/maintainer-list.nix`.
- Tested via `nix-build`; `passthru.updateScript` wired for future autobumps.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527640
base-commit: 22c78c0c759598074020618d6c0fd6f1641f26b8
