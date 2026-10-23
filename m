From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Fri, 23 Oct 2026 15:37:04 +0000
Message-ID: <563157.c6368628859@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6368628859
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Scout branch](https://github.com/NixOS/nixpkgs/compare/master...anund:nixpkgs:rocm10-scout) complete with a working package set. In current form the branch has to be review locally where you can tell git to try harder on the rename detection. (`git log --date-order --stat --patch -C -C`). With that you can follow per commit. Largely needed to touch each package individually as the changes from the current PR are a mix of helpful and harmful with little pattern.
Leaves out:
- https://github.com/NixOS/nixpkgs/pull/576039 (broken on master, 'fixed' in later release)
- @GZGavinZhao isa compatibility patches from ~7.1.1 (some guidance on which things need rebasing in which places would be appreciated)

Requires:
- https://github.com/NixOS/nixpkgs/pull/575569
- https://github.com/NixOS/nixpkgs/pull/576039 (mostly so I can rebase over it rather than merge conflict my way along)

It does not attempt to get get all consumers working with `rocmPackages_10`. `torch` via `rocprofiler-sdk` (see [here](https://github.com/ROCm/rocm-systems/pull/7789)) is a problematic dependent for `rocm 10.0`. 

Suggestions on convincing github's diff to play along? First thing that comes to mind:

1. Create a mess of a first PR https://github.com/NixOS/nixpkgs/compare/master...anund:nixpkgs:rocm10-init
2. Cherry pick commits originally made against empty directories over the duplicate copies of 7 now sitting in 10
That allows PR's like https://github.com/anund/nixpkgs/compare/rocm10-init...anund:nixpkgs:rocm10-llvm while leaving a bit of a mess in the 10 folder.

With the exception of an early bulk bump and `clr` most PR's can be either per package or groups of packages. Landmarks are roughly: `LLVM`, `clr`, version only, bulk package update, small change packages, `rocprfiler-sdk`, `hipblaslt`, `hipsparselt`, `composablekernel`, `miopen`, `complete package set`, out of package changes.
