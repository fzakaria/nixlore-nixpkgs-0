From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: godot3
Date: Sat, 17 Jan 2026 12:22:35 +0000
Message-ID: <481009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481009
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-shell -p godot3`, or including godot3 in your systemPackages running unstable

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/318403015

### Relevant log output
```console
[Initial build] Compiling ==> thirdparty/embree/kernels/common/device.cpp
[Initial build] Compiling ==> thirdparty/embree/kernels/common/stat.cpp
In file included from thirdparty/embree/kernels/common/scene_curves.h:10,
                 from thirdparty/embree/kernels/common/device.cpp:9:
thirdparty/embree/kernels/common/../subdiv/bezier_curve.h: In function ‘std::ostream& embree::operator<<(std::ostream&, const QuadraticBezierCurve<V>&)’:
thirdparty/embree/kernels/common/../subdiv/bezier_curve.h:138:56: error: ‘const struct embree::QuadraticBezierCurve<V>’ has no member named ‘u’ [-Wtemplate-body]
  138 |         return cout << "QuadraticBezierCurve ( (" << a.u.lower << ", " << a.u.upper << "), " << a.v0 << ", " << a.v1 << ", " << a.v2 << ")";
      |                                                        ^
thirdparty/embree/kernels/common/../subdiv/bezier_curve.h:138:77: error: ‘const struct embree::QuadraticBezierCurve<V>’ has no member named ‘u’ [-Wtemplate-body]
  138 |         return cout << "QuadraticBezierCurve ( (" << a.u.lower << ", " << a.u.upper << "), " << a.v0 << ", " << a.v1 << ", " << a.v2 << ")";
      |                                                                             ^
In file included from thirdparty/embree/kernels/common/../bvh/../geometry/spherei_intersector.h:7,
                 from thirdparty/embree/kernels/common/../bvh/../geometry/curve_intersector_virtual.h:20,
                 from thirdparty/embree/kernels/common/../bvh/bvh_factory.h:10,
                 from thirdparty/embree/kernels/common/../bvh/bvh4_factory.h:6,
                 from thirdparty/embree/kernels/common/device.cpp:19:
thirdparty/embree/kernels/common/../bvh/../geometry/pointi.h: In function ‘std::ostream& embree::operator<<(std::ostream&, const PointMi<M>&)’:
thirdparty/embree/kernels/common/../bvh/../geometry/pointi.h:215:51: error: ‘const struct embree::PointMi<M>’ has no member named ‘v0’ [-Wtemplate-body]
  215 |       return cout << "Line" << M << "i {" << line.v0 << ", " << line.geomID() << ", " << line.primID() << "}";
      |                                                   ^~
scons: *** [thirdparty/embree/kernels/common/device.x11.opt.tools.x86_64.o] Error 1
scons: building terminated because of errors.
[Time elapsed: 00:09:48.768]
```
### Additional context

None to add.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

```
### Notify maintainers

@shiryel
@corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481009
