From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudaPackages: remove 11.0-11.7
Date: Mon, 04 Aug 2025 02:26:33 +0000
Message-ID: <430797.c3148940658@nixpkgs.nixlore.dev>
In-Reply-To: <430797@nixpkgs.nixlore.dev>
References: <430797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430797#issuecomment-3148940658
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the failures look weird, except for the Jetson failures -- nsight_systems isn't supported on the Jetson, and it shouldn't build by way of being either broken or having `meta.badPlatforms` set. The error about `src` is because we set it to `null` on unsupported platforms, since there's no binary for us to point to.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430797 --extra-nixpkgs-config '{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
}'`
Commit: `b21e0a58d3f628e0ee446b2887fced278071e5f9`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430797 --extra-nixpkgs-config '{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.7" ];
}'`
Commit: `b21e0a58d3f628e0ee446b2887fced278071e5f9`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cudaPackages.nsight_systems
- cudaPackages_11.nsight_systems

  :white_check_mark: 2 packages built:

- cudaPackages.nsight_compute
- cudaPackages_11.nsight_compute

---

Error logs: `aarch64-linux`

cudaPackages.nsight_systems
<pre>structuredAttrs is enabled
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Sourcing mark-for-cudatoolkit-root-hook
Sourcing auto-add-cuda-compat-runpath-hook
Running phase: qtPreHook
Running phase: unpackPhase
variable $src or $srcs should point to the source</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430797`
Commit: `b21e0a58d3f628e0ee446b2887fced278071e5f9`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages_11.nsight_compute
- cudaPackages_11.nsight_systems
