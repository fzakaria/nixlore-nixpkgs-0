From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sun, 12 Jul 2026 10:04:50 +0000
Message-ID: <498040.c4950780480@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4950780480
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-tested the CUDA build against nixos-unstable - close to building OOTB, just a few small issues:
* It seems the [DeepGEMM change](https://github.com/NixOS/nixpkgs/pull/498040#pullrequestreview-4623802780) was dropped, but it's still required
* Similarly, 0.24.0 now also requires MSA: `final.fetchFromGitHub {
        owner = "vllm-project";
        repo = "MSA";
        rev = "fee783153f3efe57e3e933c5cb7e267a7cebcfb5";
        fetchSubmodules = true;
        hash = "sha256-4yNoYnGK0eElgI01d+n0Hy54oVZLmETVRwnj2Q1/dEY=";
      };` and `FMHA_SM100_SRC_DIR`
* `humming-kernels` needs to be added to the `pythonRemoveDeps` list

Besides that, good to see that all other dependencies have left staging :)
