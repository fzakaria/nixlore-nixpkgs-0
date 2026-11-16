From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opensplat: build for `cudaCapabilities`
Date: Mon, 16 Nov 2026 22:00:52 +0000
Message-ID: <589194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589194
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `CMAKE_CUDA_ARCHITECTURES`, [OpenSplat builds only for `75;80`](https://github.com/WebODM/OpenSplat/blob/4eb1c5e157853bd2742e3c9907a4ffb861a46b1c/CMakeLists.txt#L131-L133).

Now we pass `cudaPackages.flags.cmakeCudaArchitecturesString` instead.

Assisted-By: Claude Opus 5.5

Found wile working on : #587421

Also adds @81reap as a maintainer to help :)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A opensplat -A opensplatWithCuda
/nix/store/w81mpqjqdkywdp6dx57506bhh22i7i90-opensplat-1.1.5
/nix/store/rj7kwknk8b0h3zjy853rkzma3ay16q78-opensplat-1.1.5
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```opensplat-scene.py
import json
import math
import pathlib
import random
import sys

size = 64
focal = 64.0
point_count = 300
camera_distance = 3.0
camera_angles = [0, 90, 180, 270]

scene = pathlib.Path(sys.argv[1])
(scene / "images").mkdir(parents=True, exist_ok=True)

random.seed(0)
points = [
    (
        [random.uniform(-0.5, 0.5) for _ in range(3)],
        [random.randrange(256) for _ in range(3)],
    )
    for _ in range(point_count)
]

with open(scene / "points.ply", "w") as ply:
    ply.write(f"ply\nformat ascii 1.0\nelement vertex {point_count}\n")
    ply.write("property float x\nproperty float y\nproperty float z\n")
    ply.write("property uchar red\nproperty uchar green\nproperty uchar blue\nend_header\n")
    for position, colour in points:
        ply.write(" ".join(map(str, position + colour)) + "\n")


def camera_to_world(angle):
    # nerfstudio cameras look along their -Z axis, with +Y up.
    a = math.radians(angle)
    eye = [camera_distance * math.sin(a), 0.0, camera_distance * math.cos(a)]
    back = [math.sin(a), 0.0, math.cos(a)]
    right = [math.cos(a), 0.0, -math.sin(a)]
    up = [0.0, 1.0, 0.0]
    return [[right[i], up[i], back[i], eye[i]] for i in range(3)] + [[0, 0, 0, 1]]


def render(matrix):
    image = bytearray(size * size * 3)
    right, up, back, eye = ([matrix[i][j] for i in range(3)] for j in range(4))
    visible = []
    for position, colour in points:
        offset = [position[i] - eye[i] for i in range(3)]
        depth = -sum(offset[i] * back[i] for i in range(3))
        x = focal * sum(offset[i] * right[i] for i in range(3)) / depth + size / 2
        y = -focal * sum(offset[i] * up[i] for i in range(3)) / depth + size / 2
        visible.append((depth, x, y, colour))
    for _, x, y, colour in sorted(visible, reverse=True):
        for py in range(int(y) - 1, int(y) + 2):
            for px in range(int(x) - 1, int(x) + 2):
                if 0 <= px < size and 0 <= py < size:
                    image[(py * size + px) * 3 : (py * size + px) * 3 + 3] = bytes(colour)
    return image


frames = []
for angle in camera_angles:
    matrix = camera_to_world(angle)
    name = f"images/view{angle:03d}.ppm"
    (scene / name).write_bytes(f"P6 {size} {size} 255\n".encode() + render(matrix))
    frames.append({"file_path": name, "transform_matrix": matrix})

transforms = {
    "camera_model": "OPENCV",
    "w": size,
    "h": size,
    "fl_x": focal,
    "fl_y": focal,
    "cx": size / 2,
    "cy": size / 2,
    "ply_file_path": "points.ply",
    "frames": frames,
}
(scene / "transforms.json").write_text(json.dumps(transforms, indent=2))
print(f"{scene}: {point_count} points, {len(frames)} views of {size}x{size}")
```
```bash
$ nix-shell -p python3 --run "python3 -I opensplat-scene.py opensplat-scene"
opensplat-scene: 300 points, 4 views of 64x64

$ result=$(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A opensplatWithCuda) && "$result"/bin/opensplat opensplat-scene -n 300 -o opensplat-scene/splat.ply 2>&1 | grep -E "^Using|^Step (10|100|200|300):|^Wrote .*ply"
Using CUDA
Step 10: 0.385827 [3%]
Step 100: 0.362632 [33%]
Step 200: 0.272581 [66%]
Step 300: 0.0990243 [100%]
Wrote opensplat-scene/splat.ply

$ result=$(nix-build --no-out-link -A opensplat) && "$result"/bin/opensplat opensplat-scene -n 30 -o "$PWD"/opensplat-scene/splat-cpu.ply 2>&1 | grep -E "^Using|^Step (10|30):|^Wrote .*ply"
Using CPU
Step 10: 0.38896 [33%]
Step 30: 0.376784 [100%]
Wrote /home/reap/Desktop/nixpkgs/opensplat-scene/splat-cpu.ply
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 589194 --no-shell --print-result

================================================================================
PR #589194: opensplat: build for `cudaCapabilities`
================================================================================
Author: 81reap
Branch: 81reap:opensplat-1.1.5-check -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/589194
--------- Report for 'x86_64-linux' ---------
3 packages built:
opensplat opensplatWithCuda opensplatWithRocm

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-589194-3/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589194`
Commit: `abae083d0d34ebc8f53e2497aa9f29db0e202bcb`

---
### `x86_64-linux`
<details>
  <summary>✅ 3 packages built:</summary>
  <ul>
    <li>opensplat</li>
    <li>opensplatWithCuda</li>
    <li>opensplatWithRocm</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-589194-3/nixpkgs

```
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589194
base-commit: c3e89d43b477348368c026abfcfc5d3f178e267e
