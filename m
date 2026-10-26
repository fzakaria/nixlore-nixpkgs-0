From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: fix cross compilation when using find_package(Python3)
Date: Mon, 26 Oct 2026 21:03:47 +0000
Message-ID: <579238.c6427272706@nixpkgs.nixlore.dev>
In-Reply-To: <579238@nixpkgs.nixlore.dev>
References: <579238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579238#issuecomment-6427272706
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built 10 impactful pybind11 consumers both natively (x86_64-linux) and cross-compiled (`pkgsCross.aarch64-multiplatform`).

| # | Package | Native (x86_64-linux) | Cross (aarch64-multiplatform) | Notes
|---|---|---|---|---|
| 1 | yosys | ✅ built | ❌ build failed | Cross failure pre-existing on master: FindPython3 picks aarch64 python-env from PATH; pybind11 hook not loaded (hidden under `python3.withPackages`). |
| 2 | openimageio | ✅ built | ✅ built | Exercises new flags cleanly. |
| 3 | opencolorio | ✅ built | ✅ built | Verified new `Python_*`/`Python3_*` flags on cmake command line. |
| 4 | openshadinglanguage | ✅ built | ⚠️ dep failed | Blocked by gcc-16.2.0-aarch64 bootstrap flake (toolchain, unrelated). |
| 5 | librealsense | ✅ built | ⚠️ dep failed | Blocked by gcc-16.2.0-aarch64 bootstrap flake. |
| 6 | cadabra2 | ✅ built | ✅ built | Exercises new flags cleanly. |
| 7 | gz-math | ✅ built | ⚠️ dep failed | Blocked by `gz-utils` cross failure (missing `gz-cmake` on `CMAKE_PREFIX_PATH` — gazebo packaging bug, unrelated). |
| 8 | simgrid | ✅ built | ❌ build failed | Cross failure pre-existing: boost 1.91 MPI/graph_parallel can't cross-build arm. |
| 9 | sherpa-onnx | ⚠️ dep failed | ⚠️ dep failed | Blocked by onnxruntime → openvino → `python3.14-typer` test flake (unrelated). |
| 10 | autodiff | ⚠️ dep failed | ⚠️ dep failed | Native: blocked via python3-env/typer chain. Cross: gcc-16.2.0 bootstrap flake. |

### Totals

|  | Native | Cross |
|---|---|---|
| ✅ Built | **8 / 10** | **3 / 10** |
| ❌ Build failed (own) | 0 | 2 (both pre-existing on master) |
| ⚠️ Blocked by failed dep | 2 | 5 |
| **PR-attributable failures** | **0** | **0** |

Legend: ✅ built · ❌ this package's own build failed · ⚠️ not attempted
because a dependency failed
