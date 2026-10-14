From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 16:25:24 +0000
Message-ID: <573885.rc4273441630@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.5680940d9e48@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.5680940d9e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4273441630
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -399,6 +400,22 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
> [...]
> +    # ROCm 10's rocprofiler-sdk ships an OMPT plugin whose one-time init dlopens a
> +    # library while libomp holds its (non-recursive) init ticket lock: OpenBLAS's
> +    # constructor queries the CPU count -> libomp __kmp_middle_initialize ->
> +    # ompt_pre_init -> rocprofiler-sdk -> dlopen -> OpenBLAS ctor -> libomp again,
> +    # busy-waiting on the held lock forever, so `import torch` hangs (surfaced as a
> +    # pythonImportsCheck hang; also hits runtime, e.g. vllm). Disable the OMPT tool
> +    # interface by default (setdefault, so a user wanting rocprofv3 can override).
> +    sed -i '/^    if USE_GLOBAL_DEPS:$/i\    os.environ.setdefault("OMP_TOOL", "disabled")' torch/__init__.py

Should be a patch or a use of substituteInPlace and shouldn't be modifying the runtime environment via source code changes.
