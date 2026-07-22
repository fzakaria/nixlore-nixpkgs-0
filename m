From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Wed, 22 Jul 2026 21:17:39 +0000
Message-ID: <498040.c5051666660@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5051666660
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> DeepGEMM 891d57b…: expected sha256-sQM8…, got sha256-xbgkpM….
> MSA fee7831…: expected sha256-4yNoY…, got sha256-ctH/2….

~~Seems to be my bad, sorry - I guess the hashes are only checked if there's not already a source tarball in the nix store, so I must have missed updating them. DeepGEMM should use `sha256-xbgkpMvh5NXuTk7nXkgPs9Pa91XQaTXRronHnSGPfHM=` and MSA needs `sha256-ctH/2CKWLez20KhGoWKYBYHU5EgmfYJ/zBwkV0p//iI=`.~~

EDIT: Actually what's missing is `fetchSubmodules = true`. The vllm build would fail without these due to submodule headers. The hashes I provided in my patch were created with submodules (but then I accidentally dropped the fetchSubmodules line), so that's why they didn't match this PR!

> flashinfer 0.6.4: runtime has dependency requests missing.
> outlines 1.2.12: runtime has dependency pillow missing.

Yeah `pkgs/development/python-modules/flashinfer/default.nix` now needs `requests` added to `dependencies = [ ... ]`. This was genuinely missing before already, but previously `torch` was covering `requests` until its derivation got cleaned up. Seems like this went unnoticed since flashinfer is only ever used in CUDA paths.

Similarly, `pkgs/development/python-modules/outlines/default.nix` needs `pillow` in its dependencies.

I rebuilt vllm with CUDA once again now to make sure it passes with these changes applied.
