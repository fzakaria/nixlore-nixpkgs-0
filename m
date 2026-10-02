From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] video2x: fix build with ncnn >= 20250916
Date: Fri, 02 Oct 2026 05:42:07 +0000
Message-ID: <569305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569305
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncnn 20250916 removed `Option::use_shader_pack8`. video2x's bundled
`librife_ncnn_vulkan` still checks it in `src/warp.cpp`, so video2x fails to
build with the pending ncnn bump (#443347):

```
third_party/librife_ncnn_vulkan/src/warp.cpp:62:13: error: 'const class ncnn::Option' has no member named 'use_shader_pack8'
```

This applies the upstream fix, k4yt3x/librife-ncnn-vulkan@f1de3a9 ("remove
pack8 shader to fix build"), which video2x's own master already uses. The
commit's ncnn submodule bump is excluded, since we build against nixpkgs' ncnn.
The patch can be dropped once a video2x release includes that submodule commit.

The patch works with both versions, so this can merge before or after the bump:

- current master (ncnn 20250503): builds, install check passes
- with #443347 (ncnn 20260526): builds, install check passes, `video2x --list-devices` finds the Vulkan GPU

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (`--version`, `--list-devices`; no upscale run)
- [x] Fits CONTRIBUTING.md

cc @matteopacini (maintainer)


🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569305
base-commit: 55ce8b46882d97694fccf0c326224d97ccaa6f43
