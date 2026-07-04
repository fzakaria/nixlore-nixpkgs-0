From: "Aram Panasenco" <panasenco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picasim: init at 1.4.0
Date: Sat, 04 Jul 2026 23:23:58 +0000
Message-ID: <538531.patch.effb8e91e94d@nixpkgs.nixlore.dev>
In-Reply-To: <538531@nixpkgs.nixlore.dev>
References: <538531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538531/commits/effb8e91e94d4263cf47b38c1662d7327baea341
X-GitHub-Login: panasenco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

R/C flight simulator by Rowlhouse. The upstream license is PolyForm

Noncommercial 1.0.0, which has no entry in lib.licenses, so lib.licenses.unfree is used instead.

Pinned to the Linux-platform merge commit 5b2c5871 rather than the v1.4.0 git tag (a1561069): the tag sits on a diverged line that lacks source/PicaSim/Platform/PlatformSDL.cpp and the Linux packaging script, so the Linux build assumptions don't apply there. Upstream self-IDs as Version 1.4.0 (VERSIONS.txt) at this commit too.

Vendored submodules (SDL2, SDL2_net, openal-soft, imgui, stb, glm) are kept via fetchSubmodules=true — upstream builds them in-tree and has no find_package(SDL2) path. VR is forced off (find_package(OpenXR) would fail without an OpenXR input). The runtime wrapper chdir's into $out so the app resolves its SystemData/... relative paths. A freedesktop launcher and 512x512 hicolor icon ship via makeDesktopItem + copyDesktopItems.

Assisted-by: pi-coding-agent with GLM 5.2
---
[nixlore: this commit changes 53265 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/effb8e91e94d4263cf47b38c1662d7327baea341.patch
