From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Sat, 21 Nov 2026 00:19:33 +0000
Message-ID: <589629.c7053981531@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7053981531
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `supportedTargets'` in `aotriton` (as well as generally throughout `rocmPackages`) filters out many actually supported ISAs (for some reason), e.g. `gfx1103`, so people (at least me) already used to rebuild the needed part of ROCm set each time something changes.

It'd be nice to have a more cleanly defined way `gpuTargets` are inherited between packages. Would have been even better if packages were taking only one target ISA, rather than a list, because the present way some packages do support an ISA, while their build input doesn't, which is very strange.
