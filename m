From: "mikidep" <mikidep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: meerk40t
Date: Sun, 16 Aug 2026 09:17:36 +0000
Message-ID: <553265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553265
X-GitHub-Login: mikidep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix shell nixpkgs/0e251e2#meerk40t` fails with the attached log. Branch 26.05 works fine.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/xm47lhl68jfc63vfi7pa7svy9q02zxn5-MeerK40t-0.9.8000.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/flbpc7ffsb4h6ngzv45ab7pncvv628s9-MeerK40t-0.9.8000
         /nix/store/g0mcf39wl787kig5wgz87rdnszrj4dc9-MeerK40t-0.9.8000-dist
       Last 25 log lines:
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/source/test/test_geomstr.py", line 2242, in test_simplify_settings
       >     simplified = geometry.simplify(0.01, inplace=True)
       >   File "/build/source/meerk40t/tools/geomstr.py", line 5530, in simplify
       >     simplified = _rdp(np.array(points), tolerance)
       >   File "/build/source/meerk40t/tools/geomstr.py", line 5508, in _rdp
       >     mask = _mask(points, epsilon)
       >   File "/build/source/meerk40t/tools/geomstr.py", line 5494, in _mask
       >     distances = _compute_distances(
       >         local_points, points[start_index], points[last_index]
       >     )
       >   File "/build/source/meerk40t/tools/geomstr.py", line 5478, in _compute_distances
       >     return abs(np.cross(line, start - points)) / line_length  # 2D case
       >                ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/dqlkbzknp8j79084x37a5ac6qfbyqjqs-python3.14-numpy-2.5.1/lib/python3.14/site-packages/numpy/_core/numeric.py", line 1679, in cross
       >     raise ValueError(
       >     ...<2 lines>...
       >     )
       > ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 2 dimensional instead.
       >
       > ----------------------------------------------------------------------
       > Ran 258 tests in 51.045s
       >
       > FAILED (errors=4)
       For full logs, run:
         nix log /nix/store/xm47lhl68jfc63vfi7pa7svy9q02zxn5-MeerK40t-0.9.8000.drv
```
### Additional context

Hydra is giving me Error 500 when searching so that's fun.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.11 (Zokor), 26.11.20260728.35f54bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/yybhs1ybhvk6w56gjywq2x9ipdpx6dd9-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553265
