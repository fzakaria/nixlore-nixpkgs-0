From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudnn-frontend: build fails
Date: Wed, 22 Jul 2026 22:01:06 +0000
Message-ID: <544701.c5052071275@nixpkgs.nixlore.dev>
In-Reply-To: <544701@nixpkgs.nixlore.dev>
References: <544701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544701#issuecomment-5052071275
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently bisecting with:

```console
[connorbaker@nixos-desktop:~/nixpkgs]$ git bisect start 
status: waiting for both good and bad commits

[connorbaker@nixos-desktop:~/nixpkgs]$ git bisect bad HEAD
status: waiting for good commit(s), bad commit known

[connorbaker@nixos-desktop:~/nixpkgs]$ git bisect good b26384ff1fcdb7d795266d2434c9aa7c16c5a8ab
Bisecting: 11084 revisions left to test after this (roughly 14 steps)
[b9229a23da06120484f891d0720ba4aa88332353] aliyun-cli: 3.4.2 -> 3.4.5 (#539327)

[connorbaker@nixos-desktop:~/nixpkgs]$ git bisect run nix build -f . --argstr system x86_64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }' cudaPackages.cudnn-frontend --no-link --builders ''
running 'nix' 'build' '-f' '.' '--argstr' 'system' 'x86_64-linux' '--arg' 'config' '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }' 'cudaPackages.cudnn-frontend' '--no-link' '--builders' ''
```

Anyone have any recommendations for how to parallelize git bisect in the context of Nix builds?

---

EDIT: Bisection says the first bad commit is https://github.com/NixOS/nixpkgs/commit/09614c7c7db1f2fc7ce9c6f7b2a067160e43bd7f (#529977).

---

EDIT2: Tested various versions of CMake, build works up through v4.1.6 and fails with v4.2.0. Assuming the failure is CUDA-specific, diffing these two should show the cause of the breakage:

- https://github.com/Kitware/CMake/commits/v4.1.6/Modules/FindCUDAToolkit.cmake
- https://github.com/Kitware/CMake/commits/v4.2.0/Modules/FindCUDAToolkit.cmake

---

EDIT3: Started working up through commits affecting FindCUDAToolkit.cmake, it breaks at https://github.com/Kitware/CMake/commit/a345c0e193dc97e526b7877e0fde542b415805a5. Still trying to figure out why.

---

EDIT4: Working on a PR to clean up the setup hooks and resolve this.
