From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: 0.12.3 -> 0.12.5
Date: Fri, 17 Oct 2025 03:34:40 +0000
Message-ID: <452000.c3413694452@nixpkgs.nixlore.dev>
In-Reply-To: <452000@nixpkgs.nixlore.dev>
References: <452000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452000#issuecomment-3413694452
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova Do you know what's going on? Several of the `rocmPackages` libs in master (eg `rocblas`, `hipblas`, `rocsolver`, but *not* `hipblas-common`) seem to fail with the same (following) error message; I'm guessing one package is at fault and the others depend on it. I suspect that the the problem is somehow related to [these lines in the `rocblas` package](https://github.com/NixOS/nixpkgs/blob/c81b4b1acb28b9b8ac4eebdda28281682a839cab/pkgs/development/rocm-modules/6/rocblas/default.nix#L136-L140).

```
error:
       … while setting up the build environment

       error: getting attributes of path '/nix/store/04x9sfq554jgzhafdkpyznpk0azglwp0-Extend-rocBLAS-HIP-ISA-compatibility.patch': No such file or directory
```
