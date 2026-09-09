From: "barstoolbluz" <steve@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs/cuda: document third-party pre-built CUDA binary cache
Date: Wed, 09 Sep 2026 18:01:28 +0000
Message-ID: <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
In-Reply-To: <561684@nixpkgs.nixlore.dev>
References: <561684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561684/commits/1118dbf97b7256680cb3218fa16075fbf39f4bca
X-GitHub-Login: barstoolbluz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@Gmail.com>
---
 doc/languages-frameworks/cuda.section.md | 21 +++++++++++++++++++++
 doc/redirects.json                       |  3 +++
 2 files changed, 24 insertions(+)

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 3b2d77ff192b..8b3b0d655e74 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -47,6 +47,27 @@ Certain CUDA capabilities are not targeted by default, including capabilities be
 
 The `cudaForwardCompat` boolean configuration option determines whether PTX support for future hardware is enabled.
 
+### Pre-built CUDA packages {#cuda-pre-built-packages}
+
+NVIDIA CUDA packages are generally unfree, so `cache.nixos.org` does not provide them. This same constraint applies to CUDA-enabled packages whose closures depend on proprietary NVIDIA software. This includes packages such as PyTorch and ONNX Runtime, which because of their large transitive closures, require considerable resources to build.
+
+Flox is [one of the providers](https://discourse.nixos.org/t/nix-flox-nvidia-opening-up-cuda-redistribution-on-nix/69189) that NVIDIA works with to redistribute CUDA libraries and runtime packages. Flox also distributes PyTorch and other CUDA-enabled packages whose Nix store closures include proprietary NVIDIA software.
+
+Flox builds the [release-cuda jobset](https://github.com/nixos/nixpkgs/blob/master/pkgs/top-level/release-cuda.nix) and pushes the store paths to its public binary cache.
+
+| | |
+| --- | --- |
+| Cache URL | `https://cache.flox.dev` |
+| Public Key | `flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs=` |
+
+Flox evaluates and builds CUDA packages against revisions from its own Nixpkgs fork at `https://github.com/flox/nixpkgs`, which tracks the upstream `nixos-unstable` branch across four Flox-maintained branches (`unstable`, `staging`, `stable`, and `lts`). These branch names describe _Flox’s_ Nixpkgs update schedules, _not_ the stability of the software they reference. In general Flox’s `unstable` branch tracks upstream `nixos-unstable` most closely, sampling and updating on a daily schedule.
+
+Notably, Flox does not currently build against Nixpkgs [release channels](#how-channels-work), so users that pin to revisions from these channels are unlikely to get a cache hit from the Flox binary cache. Because different Nixpkgs revisions can produce different store paths for the same package, using a Nixpkgs revision that Flox builds against significantly increases the likelihood of a cache hit.
+
+For instructions on configuring Nix to use the Flox binary cache, maximizing the likelihood of CUDA cache hits, and controlling which builds query the cache, see [CUDA packages in the Flox Catalog and binary cache](https://flox.dev/docs/concepts/cuda-catalog-and-cache) in Flox’s documentation.
+
+**Note**: The pre-built CUDA software in the Flox binary cache is based entirely on the work of the [Nixpkgs CUDA maintainers](https://nixos.org/community/teams/cuda/). The CUDA team packages NVIDIA CUDA software for Nixpkgs and tests CUDA-enabled packages against CUDA dependencies to verify that they build and link correctly. CUDA-on-Nix would not be a reality without this team.
+
 ### Modifying CUDA package sets {#cuda-modifying-cuda-package-sets}
 
 CUDA package sets are defined in `pkgs/top-level/cuda-packages.nix`. A CUDA package set is created by `callPackage`-ing `pkgs/development/cuda-modules/default.nix` with an attribute set `manifests`, containing NVIDIA manifests for each redistributable. The manifests for supported redistributables are available through `_cuda.manifests` and live in `pkgs/development/cuda-modules/_cuda/manifests`.
diff --git a/doc/redirects.json b/doc/redirects.json
index f349a294f71c..7ee606e032bd 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -64,6 +64,9 @@
   "cuda-passthru-tests": [
     "index.html#cuda-passthru-tests"
   ],
+  "cuda-pre-built-packages": [
+    "index.html#cuda-pre-built-packages"
+  ],
   "cuda-specifying-what-devices-to-expose-to-the-container": [
     "index.html#cuda-specifying-what-devices-to-expose-to-the-container",
     "index.html#specifying-what-devices-to-expose-to-the-container"
