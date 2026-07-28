From: "Sittymin" <Sittymin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Tue, 28 Jul 2026 15:01:29 +0000
Message-ID: <541907.c5105843999@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5105843999
X-GitHub-Login: Sittymin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `intel-ocloc` is inside [`intel-compute-runtime`](https://github.com/NixOS/nixpkgs/blob/f35e9e85dc87c3333aca7897e653c291198f08cc/pkgs/by-name/in/intel-compute-runtime/package.nix).

However, [`intel/compute-runtime@bbe11205e3`](https://github.com/intel/compute-runtime/commit/bbe11205e3#diff-c42e2d42b12df261cbf12e3c039b5f8f0c9beb9e5e0204bd45ad9915cd1f54fbR446) changed the binary name to `ocloc-<version>`, which broke compatibility with [Blender's CMake configuration](https://projects.blender.org/blender/blender/src/branch/blender-v5.2-release/intern/cycles/cmake/external_libs.cmake#L155-L157).

Following commit [`cffd5c74c1`](https://github.com/intel/compute-runtime/commit/cffd5c74c1), setting [this](https://github.com/Sittymin/NUR/blob/fda496d01894a04a9eebd20cfe775dbd2d2e9c9f/pkgs/blender/default.nix#L7-L9) fixed the issue.
