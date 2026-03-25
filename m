From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: blender (on aarch64-linux)
Date: Wed, 25 Mar 2026 14:08:54 +0000
Message-ID: <503387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503387
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

try building blender on aarch64-linux

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325054083

### Relevant log output

```console
[  4%] Generating node_uv_map.oso
[  4%] Generating node_principled_bsdf.oso
[  4%] Generating node_rgb_to_bw.oso
[  4%] Built target cycles_osl_shaders
[  4%] Building CXX object intern/cycles/integrator/CMakeFiles/cycles_integrator.dir/shader_eval.cpp.o
[  4%] Building CXX object intern/cycles/kernel/CMakeFiles/cycles_kernel.dir/device/hip/kernel.cpp.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/multiview/projection.cc.o
[  4%] Building CXX object intern/cycles/kernel/CMakeFiles/cycles_kernel.dir/device/hiprt/kernel.cpp.o
[  4%] Building CXX object intern/cycles/integrator/CMakeFiles/cycles_integrator.dir/work_balancer.cpp.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/multiview/triangulation.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/numeric/numeric.cc.o
[  4%] Building CXX object intern/cycles/integrator/CMakeFiles/cycles_integrator.dir/work_tile_scheduler.cpp.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/numeric/poly.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/bundle.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/camera_intrinsics.cc.o
[  4%] Linking CXX static library ../../../lib/libcycles_integrator.a
[  4%] Built target cycles_integrator
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/detect.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/distortion_models.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/initialize_reconstruction.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/intersect.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/keyframe_selection.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/modal_solver.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/packed_intrinsics.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/pipeline.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/reconstruction.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/reconstruction_scale.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/resect.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/simple_pipeline/tracks.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/tracking/brute_region_tracker.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/tracking/hybrid_region_tracker.cc.o
[  4%] Linking CXX static library ../../../lib/libcycles_kernel.a
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/tracking/klt_region_tracker.cc.o
[  4%] Built target cycles_kernel
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/tracking/pyramid_region_tracker.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/tracking/retrack_region_tracker.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/tracking/track_region.cc.o
[  4%] Building CXX object intern/libmv/CMakeFiles/bf_intern_libmv.dir/libmv/tracking/trklt_region_tracker.cc.o
[  4%] Linking CXX static library ../../lib/libbf_intern_libmv.a
[  4%] Built target bf_intern_libmv
make: *** [Makefile:166: all] Error 2
```

### Additional context

hydra's logs differ from the ones I got on my machine - the logs I posted above are mine

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/wpr3cbq6kshrzggq3acdb78mm9cyfv05-source`

### Notify maintainers

@amarshall 
@veprbl 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503387
