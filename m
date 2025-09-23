From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron: fix LLVM 21+ build by backporting patch
Date: Tue, 23 Sep 2025 01:50:22 +0000
Message-ID: <445370.rc2370800990@nixpkgs.nixlore.dev>
In-Reply-To: <445370.r3255785569@nixpkgs.nixlore.dev>
References: <445370@nixpkgs.nixlore.dev> <445370.r3255785569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445370#discussion_r2370800990
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/patches/fix-enum-out-of-range-ub.patch b/pkgs/applications/networking/browsers/chromium/patches/fix-enum-out-of-range-ub.patch

Please don't vendor this patch, just `fetchpatch` it, as it has been merged upstream.

See https://github.com/NixOS/nixpkgs/blob/62a71cd27891d0fa64a1649765d2b0997b9dcede/pkgs/README.md#fetching-patches for more details on this.

In the `chromium` expression, you would use `fetchpatch` (not `fetchpatch2`) with Chromium's official Gitiles at <https://chromium.googlesource.com>.
In the `electron-source` expression, you would use `fetchpatch` (not `fetchpatch2`) with Chromium's official GitHub mirror.
