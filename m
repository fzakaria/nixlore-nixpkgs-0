From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: fix dangling test chip lifetime
Date: Wed, 23 Sep 2026 06:42:56 +0000
Message-ID: <563332.c5790312937@nixpkgs.nixlore.dev>
In-Reply-To: <563332@nixpkgs.nixlore.dev>
References: <563332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563332#issuecomment-5790312937
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This looks like it might be the upstream fix](https://review.coreboot.org/c/flashrom/+/95650).

The build failures are due to vboot-utils [overriding flashrom](https://github.com/NixOS/nixpkgs/blob/47cda3c51b2dfe4f3cbfcfe23101e8a405e00f8e/pkgs/by-name/vb/vboot-utils/package.nix#L74), which is sufficiently different version that the patch doesn’t apply. vboot-utils should perhaps have its own separate package for the forked flashrom instead of an override, as it looks (at least on surface level) like [Chromium’s fork diverges from the upstream](https://chromium.googlesource.com/chromiumos/third_party/flashrom/) quite a bit?
