From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libnvshmem: add "samples" and "test" outputs to reduce the closure size
Date: Tue, 13 Oct 2026 19:39:23 +0000
Message-ID: <573633.rc4263184775@nixpkgs.nixlore.dev>
In-Reply-To: <573633.patch.f9cfe7a15666@nixpkgs.nixlore.dev>
References: <573633@nixpkgs.nixlore.dev> <573633.patch.f9cfe7a15666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573633#discussion_r4263184775
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
> @@ -73,7 +73,13 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  outputs = [ "out" ];
> +  # The examples and perftest binaries are most of the install, so they get outputs of their own.
> +  # nvshmem-info stays in 'out' because NVSHMEMConfig.cmake imports it from 'out/bin'.
> +  outputs = [
> +    "out"
> +    "samples"
> +    "test"

```suggestion
    "tests"
```
