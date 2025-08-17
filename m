From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use sha256 instead of sha256_generic
Date: Sun, 17 Aug 2025 10:42:29 +0000
Message-ID: <434430.c3194299541@nixpkgs.nixlore.dev>
In-Reply-To: <434430@nixpkgs.nixlore.dev>
References: <434430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434430#issuecomment-3194299541
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, sorry for the back and forth but... I think we can simplify that down to `sha256`

Since https://github.com/torvalds/linux/commit/e0cd3716910385ba1ccbd433c860516cf806fc71 ("crypto: sha256 - Wrap library and add HMAC support") the `sha256` module loses the alias `sha256-generic` and gains `sha256-lib`, that is certain.

However the `sha256-generic` module while it was there basically always had another alias `sha256`, since 2.6.24 https://github.com/torvalds/linux/commit/ad5d27899fdbe7a66e57fdf1af883dbd7ff88dac. So `sha256` should also work. Thanks to @Stzx for the hint.

Another data point in favor of `sha256` is the btrfs docs recommending it: https://btrfs.readthedocs.io/en/latest/Checksumming.html

> Many kernels are configured with SHA256 as built-in and not as a module. The accelerated versions are however provided by the modules and must be loaded explicitly (`modprobe sha256`) before mounting the filesystem to make use of them.
