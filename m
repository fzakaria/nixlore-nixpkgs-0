From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Wed, 12 Nov 2025 19:46:07 +0000
Message-ID: <454872.c3523621634@nixpkgs.nixlore.dev>
In-Reply-To: <454872@nixpkgs.nixlore.dev>
References: <454872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454872#issuecomment-3523621634
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RC6 6eb8c2b55de49ae2db3e39b75bcd8c2c9aa4566b gives some runtime warnings:

```bash
nix-shell --pure \
--arg config '{ allowUnfree = true; cudaSupport = true; }' \
--include nixpkgs=https://github.com/NixOS/nixpkgs/archive/6eb8c2b55de49ae2db3e39b75bcd8c2c9aa4566b.tar.gz \                                        
--packages python313Packages.vllm \
--run "vllm --version"
```
```console
unpacking 'https://github.com/NixOS/nixpkgs/archive/6eb8c2b55de49ae2db3e39b75bcd8c2c9aa4566b.tar.gz' into the Git cache...
WARNING 11-12 19:41:38 [rocm.py:34] Failed to import from amdsmi with ModuleNotFoundError("No module named 'amdsmi'")
WARNING 11-12 19:41:38 [rocm.py:45] Failed to import from vllm._rocm_C with ModuleNotFoundError("No module named 'vllm._rocm_C'")
0.11.1rc6
```
