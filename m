From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-burn: 0-unstable-2024-04-09 -> 0-unstable-2025-11-04
Date: Thu, 12 Mar 2026 20:22:37 +0000
Message-ID: <499323.c4049769046@nixpkgs.nixlore.dev>
In-Reply-To: <499323@nixpkgs.nixlore.dev>
References: <499323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499323#issuecomment-4049769046
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**WARNING:** For this software to work, you should override `cudaCapabilities` to a singleton [according to your architecture](https://developer.nvidia.com/cuda/gpus).
Tested successfully on my RTX 3060:
```
$ nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = ["8.6"]; }' -A gpu-burn

$ ./result/bin/gpu_burn
Run length not specified in the command line. Using compare file: /nix/store/1pfkjgxq6pvxyi0ilpxc94r9kwcl2cbd-gpu-burn-0-unstable-2025-11-04/share/compare.ptx
Burning for 10 seconds.
GPU 0: NVIDIA GeForce RTX 3060 (UUID: GPU-7d08a1e6-4634-499f-d58a-91bf77137f69)
cuInit returned 0 (no error)
Initialized device 0 with 11911 MB of memory (11788 MB available, using 10609 MB of it), using FLOATS
Results are 268435456 bytes each, thus performing 39 iterations
50.0%  proc'd: 39 (9172 Gflop/s)   errors: 0   temps: 41 C 
	Summary at:   Thu Mar 12 09:20:48 PM CET 2026

90.0%  proc'd: 78 (9508 Gflop/s)   errors: 0   temps: 59 C 
	Summary at:   Thu Mar 12 09:20:52 PM CET 2026

100.0%  proc'd: 117 (9475 Gflop/s)   errors: 0   temps: 62 C 
Killing processes with SIGTERM (soft kill)
Freed memory for dev 0
Uninitted cublas
done

Tested 1 GPUs:
	GPU 0: OK
```
