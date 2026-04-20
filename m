From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 20 Apr 2026 10:35:42 +0000
Message-ID: <498612.c4279911635@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4279911635
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `NV_BUILD_SUPPORTS_HMM`: I traced this flag via `git blame` back to PR #130153. After extracting and grepping through the driver versions currently available in nixpkgs, I found that this flag (and the internal issue number mentioned in that PR) **only exists** in the legacy 390 driver.

It is completely absent in all newer releases, including all datacenter drivers. ~~(As a side note, the 390 driver currently fails to build on `master` anyway).~~ So this flag is no longer relevant here.
