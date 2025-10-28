From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: nsys-ui: No such file or directory
Date: Tue, 28 Oct 2025 15:53:36 +0000
Message-ID: <445783.c3457208209@nixpkgs.nixlore.dev>
In-Reply-To: <445783@nixpkgs.nixlore.dev>
References: <445783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445783#issuecomment-3457208209
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure you're setting `config.cudaSupport`: https://nixos.org/manual/nixpkgs/stable/#cuda-configuring-nixpkgs-for-cuda.

Additionally, if you run with `--show-trace --trace-verbose` you should see details about why CUDA packages are marked as broken.

EDIT: Sorry, reading comprehension isn't one of my strengths.

With `master` as of a few minutes ago, I was able to reproduce:
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nix shell --show-trace --trace-verbose --impure --expr 'with builtins; with import (getFlake github:NixOS/nixpkgs/9c30e46fd4c87caef7486495d571179ac3810081) { config = { allowUnfree = true; cudaSupport = true; }; }; cudaPackages.nsight_systems.out' --command 'nsys-ui'
error: unable to execute 'nsys-ui': No such file or directory
```
Curiously, `nsys` works:
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nix shell --show-trace --trace-verbose --impure --expr 'with builtins; with import (getFlake github:NixOS/nixpkgs/9c30e46fd4c87caef7486495d571179ac3810081) { config = { allowUnfree = true; cudaSupport = true; }; }; cudaPackages.nsight_systems.out' --command 'nsys'
 usage: nsys [--version] [--help] <command> [<args>] [application] [<application args>]

 The most commonly used nsys commands are:
	profile       Run an application and capture its profile into a nsys-rep file.
	launch        Launch an application ready to be profiled.
	start         Start a profiling session.
	stop          Stop a profiling session and capture its profile into a nsys-rep file.
	cancel        Cancel a profiling session and discard any collected data.
	service       Launch the Nsight Systems data service.
	stats         Generate statistics from an existing nsys-rep or SQLite file.
	status        Provide current status of CLI or the collection environment.
	shutdown      Disconnect launched processes from the profiler and shutdown the profiler.
	sessions list List active sessions.
	export        Export nsys-rep file into another format.
	analyze       Identify optimization opportunities in a nsys-rep or SQLITE file.
	recipe        Run a recipe for multi-node analysis.
	nvprof        Translate nvprof switches to nsys switches and execute collection.

 Use 'nsys --help <command>' for more information about a specific command.

 To run a basic profiling session:   nsys profile ./my-application
 For more details see "Profiling from the CLI" at https://docs.nvidia.com/nsight-systems
```
Building and looking at `bin`:
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ ls -la ./result/bin/
total 8
dr-xr-xr-x 2 root root  4 Jan  1  1970 .
dr-xr-xr-x 7 root root  8 Jan  1  1970 ..
lrwxrwxrwx 1 root root 24 Jan  1  1970 nsys -> ../target-linux-x64/nsys
lrwxrwxrwx 1 root root 25 Jan  1  1970 nsys-ui -> ../host-linux-x64/nsys-ui
```
Frustratingly, it looks like the shebang in `nsys-ui` isn't patched:
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ head ./result/host-linux-x64/nsys-ui
#!/bin/bash

# SPDX-FileCopyrightText: Copyright (c) 2014-2023 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
# SPDX-License-Identifier: LicenseRef-NvidiaProprietary
#
# NVIDIA CORPORATION, its affiliates and licensors retain all intellectual
# property and proprietary rights in and to this material, related
# documentation and any modifications thereto. Any use, reproduction,
# disclosure or distribution of this material and related documentation
# without an express license agreement from NVIDIA CORPORATION or
```
I verified my fix on an Ubuntu system (which has `/bin/bash`) by running `./result/bin/nsys-ui` directly... I'll take another swing at fixing it when I get the chance!
