From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: 26.05 -> 26.11.1
Date: Fri, 06 Nov 2026 08:48:08 +0000
Message-ID: <583758.c6680953943@nixpkgs.nixlore.dev>
In-Reply-To: <583758@nixpkgs.nixlore.dev>
References: <583758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583758#issuecomment-6680953943
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  ✅ 11 packages built:

- blender
- blender-oneapi
- f3d
- openusd
- blendfarm
- python313Packages.openusd
- python314Packages.f3d
- python314Packages.openusd
- exhibit
- vtk_9_6
- python313Packages.f3d

---

Reviewed tree: identical to the current PR head (c738064f0197: `python3Packages.openusd: 26.05 -> 26.11.1` + `blender: fix build with openusd 26.11`), built with `nixpkgs-review wip --staged` against the PR's base ed1c855b7e15 on x86_64-linux (sandboxed).

Earlier runs of this review against the first revision of the PR caught these breakages, fixed in the current head:
- f3d: 26.11's `pxrConfig.cmake` doesn't `find_dependency` OpenImageIO and Embree although the exported `hioOiio`/`sdrOsl`/`hdEmbree` targets link their imported targets → added a small patch and propagated `openimageio` and `embree`.
- blender: OpenUSD 26.11 removed `pxr/imaging/glf/drawTarget.h`, which Blender includes but doesn't use → replaced the include in `postPatch`.

(vtk_9_6 already carries the `pegtl` target workaround on master.)

This review was run and this comment posted by Claude Code (claude-opus-5-5) on my behalf.
