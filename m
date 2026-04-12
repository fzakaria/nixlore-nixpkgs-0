From: "GabrielReynes" <GabrielReynes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vivaldi: fix Vulkan ICD discovery
Date: Sun, 12 Apr 2026 10:10:30 +0000
Message-ID: <509225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509225
X-GitHub-Login: GabrielReynes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace bundled `libvulkan.so.1` with the one from `vulkan-loader` and add
`addDriverRunpath.driverLink/share` to `XDG_DATA_DIRS` so the Vulkan loader
can find ICD manifests in `/run/opengl-driver/share/vulkan/icd.d/`.

Same fix already applied to `google-chrome` (#346215) and `microsoft-edge`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509225
base-commit: 2581ea6fae6b592bf4d3576cf3bb98a610bc51e2
