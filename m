From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Sat, 21 Nov 2026 01:18:31 +0000
Message-ID: <589629.c7054992767@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7054992767
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right you'd need a local checkout on nixpkgs + manual edit to fix that issue.

For `aotriton` not updating `supportedTargets'`was an oversight in the last version update. 

I've done one pass in the past to make [clr.localGpuTargets](https://lunnova.dev/articles/nixos-nixpkgs-rocm-usage/) cover more things. Annoyingly different packages have different notions of what they support for `gpuTargets`. 

Generally the `supportedTargets` list is defined by rocm with some packages correctly delegating to `rocm-cmake` to check before building. Centralizing isn't really on the cards as individual packages may further restrict what they support or have custom patches/code to widen the list beyond the rocm support matrix.

`aotriton` supporting a fallback build when a no targets are in `supportedTargets` means the list need to be maintained during updates.

Per ISA builds: https://github.com/NixOS/nixpkgs/issues/486613 has some documentation on possible work. The nixpkgs side likely won't move any time soon unless you're interested having a go. I know `rocblas` and `hipblaslt` can be made/forced to do per ISA + aggregate builds with work only in nixpkgs (different for each package of course). I haven't looked into others.
