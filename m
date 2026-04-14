From: "descention" <descention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Tue, 14 Apr 2026 13:06:18 +0000
Message-ID: <488117.c4244103018@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4244103018
X-GitHub-Login: descention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AMD MI50 `gfx906` alongside a Radeon PRO W7500 `gfx1102`

This is handed by a list of targets for `rocmGpuTargets` as `[ "gfx906" "gfx1102" ]`. This should reduce the space/time taken by separate rocm builds.

> rocmGpuTargets or cudaSupport

Is it not possible to build a single derivation with both? `{ cudaSupport = true; rocmSupport = true; }`.

I think for your example of
```
#     rocm = { enable = true; port = 8090; package = pkgs.llama-cpp-rocm; rocmGpuTargets = [ "gfx906" ]; ... };
#     cuda = { enable = true; port = 8091; package = pkgs.llama-cpp.override { cudaSupport = true; };   ... };
```
You could use the same build via
```
let
  multi-arch = pkgs.llama-cpp.override {
     cudaSupport = true;
     rocmSupport = true;
     rocmGpuTargets = [ "gfx906" "gfx1102" ];
  };
in
#     rocm-906 = { enable = true; port = 8090; package = multi-arch; ... };
#     rocm-1102 = { enable = true; port = 8091; package = multi-arch; ... };
#     cuda = { enable = true; port = 8092; package = multi-arch; ... };
```
but at that point, you could use the modelsPreset and device property to share one port for all the gpus.
