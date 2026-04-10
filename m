From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.janim: init at 4.1.0
Date: Fri, 10 Apr 2026 18:23:38 +0000
Message-ID: <508707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508707
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JAnim is a programmatic animation engine for creating precise and smooth animations with real-time preview. Inspired by manim (3Blue1Brown's engine).
- Homepage: https://github.com/jkjkil4/JAnim
- GUI support via PySide6/Qt6 (optional, enabled by default)
- ffmpeg in PATH for render output
- Qt wrapper args forwarded through makeWrapperArgs (dontWrapQtApps pattern)
- 38 non-GL unit tests enabled; render/example tests excluded (require OpenGL context and pre-generated reference images)
- psutil.sensors_battery patched in preCheck (reads /sys, unavailable in sandbox)

- Added instable (code-instable on github) as maintainer (new nixpkgs contributor).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

### Basic functionality
- help:
```
❯ ./result/bin/janim --help
usage: janim [-h] [--lang LANG] [-v]
             [--loglevel {DEBUG,INFO,WARNING,ERROR,CRITICAL}]
             {run,write,examples,tool} ...

Programmatic animation engine for creating precise and
smooth animations with real-time feedback

positional arguments:
  {run,write,examples,tool}
    run                 Run timeline(s) from specific file
    write               Generate media file(s) of
                        timeline(s) from specific file
    examples            Show examples of JAnim
    tool                Run useful tools

options:
  -h, --help            show this help message and exit
  --lang LANG           Language code, e.g., en, zh_CN
  -v, --version
  --loglevel {DEBUG,INFO,WARNING,ERROR,CRITICAL}
                        Set the logging level (default:
                        INFO)
```
- GUI test:
	- properly worked on my machine (NVIDIA, proprietary drivers, wayland-hyprland)
```
❯ QT_QPA_PLATFORM=xcb ./result/bin/janim run bubble.py BubbleSort -c wnd_pos UR
[07:56:04 PM] INFO     ======                       cli.py:45              INFO     Building "BubbleSort"  timeline.py:212
              INFO     Finished building      timeline.py:256
                       "BubbleSort" in 0.05 s
              INFO     ======                       cli.py:52
              INFO     Constructing window          cli.py:53
              INFO     Finished constructing in     cli.py:71
                       0.19 s
              INFO     ======                       cli.py:72
```
using [package example on repo's README](https://github.com/jkjkil4/JAnim) as `bubble.py`
```python
from janim.imports import *
import numpy as np

class BubbleSort(Timeline):
    def construct(self):
        # define items
        heights = np.linspace(1.0, 6.0, 5)
        np.random.seed(123456)
        np.random.shuffle(heights)
        rects = [
            Rect(1, height,
                 fill_alpha=0.5)
            for height in heights
        ]

        group = Group(*rects)
        group.points.arrange(aligned_edge=DOWN)

        # do animations
        self.show(group)

        for i in range(len(heights) - 1, 0, -1):
            for j in range(i):
                rect1, rect2 = rects[j], rects[j + 1]

                self.play(
                    rect1.anim.color.set(BLUE),
                    rect2.anim.color.set(BLUE),
                    duration=0.15
                )

                if heights[j] > heights[j + 1]:
                    x1 = rect1.points.box.x
                    x2 = rect2.points.box.x

                    self.play(
                        rect1.anim.points.set_x(x2),
                        rect2.anim.points.set_x(x1),
                        duration=0.3
                    )

                    heights[[j, j + 1]] = heights[[j + 1, j]]
                    rects[j], rects[j + 1] = rect2, rect1

                self.play(
                    rect1.anim.color.set(WHITE),
                    rect2.anim.color.set(WHITE),
                    duration=0.15
                )
```
---

note: this is a first time new package contribution, feel free to comment on what could be done better

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508707
base-commit: 239a293f091d6f1134e66d4c3fcb2b3b0892b715
