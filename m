From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Mon, 27 Jul 2026 04:40:56 +0000
Message-ID: <546157.c5087341477@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5087341477
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We still need to do decompression in userspace for older kernels though? 

Yes! Kmod is able to dynamically support this by detecting if the running kernel supports decompression by reading the contents of /sys/module/compression. Kmod prefers the kernel decompression method when it and finit_mldule are available, and falls back to userspace decompression when that is not the case.
