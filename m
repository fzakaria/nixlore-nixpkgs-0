From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: CUDA runtime failure with NVIDIA 580 (CUDA 13 driver) + CUDA 12.8 toolkit
Date: Tue, 06 Jan 2026 05:09:02 +0000
Message-ID: <472447.c3713134759@nixpkgs.nixlore.dev>
In-Reply-To: <472447@nixpkgs.nixlore.dev>
References: <472447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472447#issuecomment-3713134759
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also run into the same issue with `koboldcpp` 1.103 using nixpkgs commit 1306659b587dc277866c7b69eb97e5f07864d8c4.

~~However, if on the same machine I run `koboldcpp` from nixpkgs `nixos-25.05` (which as of writing is commit 40ee5e1944bebdd128f9fbada44faefddfde29bd), it runs without error.~~

~~(I did that by running `nix run nixpkgs/40ee5e1#koboldcpp -- <koboldcpp command line options>`)~~

I also have a CUDA 13 driver:
```
Tue Jan  6 16:07:12 2026 
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.119.02             Driver Version: 580.119.02     CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
```
~~That makes me wonder if it's a `koboldcpp` packaging issue more than a general CUDA problem.~~

---

Actually, if I use `koboldcpp` from older nixpkgs, it just doesn't try to use CUDA at all, so it was using the CPU. So this still could be a general CUDA issue.
