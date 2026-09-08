From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt6.qtdeclarative: fix host tools for cross compilation
Date: Tue, 08 Sep 2026 08:05:53 +0000
Message-ID: <561181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561181
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Fix the native shader-tool CMake package path: `Qt6ShaderToolsTools_DIR` must point to `Qt6ShaderToolsTools`, not `Qt6ShaderTools`. Also supply the native `Qt6QuickTools_DIR` during cross compilation.

Without the shader-tool fix, an aarch64-linux to x86_64-linux build completes Qt Declarative without Qt Quick. Its configuration reports: `Qt Quick modules not built due to not finding the qtshadertools qsb tool`. After enabling Quick, configuration also needs the native Quick tools package for `Qt6::svgtoqml`.

This was found while cross-building Audacity after #559623. The changes belong in Qt Declarative rather than an Audacity-specific workaround.

## Verification
- Applied these changes through an overlay on the Audacity verification revision and built Qt Declarative on an aarch64-linux host for x86_64-linux.
- Qt Quick compiled successfully; the dependent Audacity cross-build passed Qt discovery and reached compilation.
- Evaluated the cross-build CMake flags in this branch.
- `nixfmt --check` passed.

AI assistance was used to investigate, implement, and validate this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561181
base-commit: 3230c878ec499bcaf29b1312c37de83455e3922e
