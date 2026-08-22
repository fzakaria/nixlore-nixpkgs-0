From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: expose driver libraries to NVENC probe
Date: Sat, 22 Aug 2026 21:52:59 +0000
Message-ID: <551599.c5382791586@nixpkgs.nixlore.dev>
In-Reply-To: <551599@nixpkgs.nixlore.dev>
References: <551599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551599#issuecomment-5382791586
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works, but `nixpkgs.config.cudaSupport` is materially broader than the runtime requirement here. On this flake it also selects [CUDA-enabled SuiteSparse](https://github.com/NixOS/nixpkgs/blob/fd285fb00511ad28b570e9c42bb48c5bbb6e8d20/pkgs/by-name/su/suitesparse/package.nix#L13-L20), including [NVCC, CUDART, and cuBLAS](https://github.com/NixOS/nixpkgs/blob/fd285fb00511ad28b570e9c42bb48c5bbb6e8d20/pkgs/by-name/su/suitesparse/package.nix#L39-L84), and consequently changes the GEGL/GIMP chain. The package-local OBS override avoids that package-set-wide policy and gives the probe the required RUNPATH without adding CUDA paths to the OBS closure.

[`autoAddDriverRunpath`](https://github.com/NixOS/nixpkgs/blob/fd285fb00511ad28b570e9c42bb48c5bbb6e8d20/pkgs/by-name/au/autoAddDriverRunpath/package.nix#L1-L15) itself has no CUDA dependency. Would you be open to replacing this wrapper change with the smaller packaging fix: apply that hook unconditionally in OBS and remove the [`cudaSupport` coupling](https://github.com/NixOS/nixpkgs/blob/fd285fb00511ad28b570e9c42bb48c5bbb6e8d20/pkgs/applications/video/obs-studio/default.nix#L117-L127)? That would make default OBS/NVENC work without selecting CUDA variants elsewhere.

This comment was prepared with assistance from OpenAI Codex and manually reviewed by the contributor.
