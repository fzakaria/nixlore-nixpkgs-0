From: "jne14" <jne14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11: nvidia-smi segfaults on start since patchelf 0.19.2
Date: Wed, 21 Oct 2026 10:05:08 +0000
Message-ID: <576412.c6313338110@nixpkgs.nixlore.dev>
In-Reply-To: <576412@nixpkgs.nixlore.dev>
References: <576412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576412#issuecomment-6313338110
X-GitHub-Login: jne14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming on driver 595.104.02 (RTX 4060 Laptop, PRIME offload), kernel 7.3.0, nixos-unstable 09063bd. Same SEGV_ACCERR in dl_main, same overlapping LOAD layout. The previous build (patchelf 0.15.2) of the same driver works against the same kernel module. My analysis: NixOS/patchelf#446 (comment).
