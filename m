From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: gtsam
Date: Fri, 03 Jul 2026 17:13:59 +0000
Message-ID: <538168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538168
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

[GTSAM](https://github.com/borglab/gtsam) (Georgia Tech Smoothing and
Mapping) is a widely-used C++ library for factor-graph-based optimization,
underlying a large fraction of open-source SLAM/robotics/structure-from-
motion work (ORB-SLAM-adjacent tooling, many ROS packages, various academic
SLAM stacks). BSD-3-Clause licensed.

nixpkgs currently has no `gtsam` package (confirmed via `nix search nixpkgs
gtsam`, zero results) and I couldn't find any prior packaging discussion.

## Packaging notes from getting it building under Nix myself

I've been building GTSAM as a standalone flake derivation (not yet proposed
here, wanted to raise this issue first) and ran into a few things worth
flagging for whoever picks this up:

- **Boost is only optional on unreleased dev trunk, not the latest tag.**
  `GTSAM_ENABLE_BOOST_SERIALIZATION` / `GTSAM_USE_BOOST_FEATURES` (both
  default ON) were merged 2026-05-24 and let the whole Boost dependency be
  dropped, but the latest tag (4.2.2, 2026-06-30) predates that merge - at
  that tag, `cmake/HandleBoost.cmake` unconditionally requires Boost with
  `FATAL_ERROR` if missing. So packaging against a stable tag today means
  keeping Boost as a dependency; dropping it means tracking an unreleased
  commit, which is more maintenance burden than nixpkgs typically wants for
  a new package. Might be worth waiting for (or asking upstream about) a
  tag that includes this, rather than packaging trunk.
- `GTSAM_WITH_TBB` is a separate optional flag (default ON), fine to disable
  for a smaller closure.
- The build has other common toggles worth setting explicitly for a
  library-only package: `GTSAM_BUILD_TESTS`, `GTSAM_BUILD_EXAMPLES_ALWAYS`,
  `GTSAM_BUILD_PYTHON`, `GTSAM_BUILD_UNSTABLE` (all default ON except
  Python).
- Ran into an upstream bug independent of Nix: the vendored
  `gtsam/3rdparty/cephes` math library isn't linked against libm itself
  despite calling libm functions directly, which can crash the dynamic
  linker under certain link orders. Filed
  [borglab/gtsam#2590](https://github.com/borglab/gtsam/pull/2590) for
  that; shouldn't block packaging (workaroundable via
  `CMAKE_SHARED_LINKER_FLAGS`) but worth knowing about if `libcephes-gtsam`
  loading crashes come up.

Happy to share the working (if currently unreleased-commit-pinned) flake
derivation with whoever wants to pick this up once there's a good tag to
target.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538168
