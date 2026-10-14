From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Wed, 14 Oct 2026 15:28:15 +0000
Message-ID: <563157.c6171928975@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6171928975
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the rock is ~build system and all the libraries stay external. rocm-systems, rocm-libraries, Complications come in two forms; the rock holds patches for [external and internal](https://github.com/ROCm/TheRock/tree/main/patches) projects, they're using a custom version of [patchelf](https://github.com/ROCm/TheRock/blob/main/docs/environment_setup_guide.md#patchelf) not currently present in nixpkgs.

Technically a sequence of bumps  from 7.2.4 to 7.14 to 10 is possible. Looking just at llvm 7.12 -> 7.13 takes llvm to 23, then 10 -> 10.1 takes it to 24. Nixpkgs has 23 but not 24. ([reference](https://github.com/ROCm/llvm-project/blob/therock-10.0/llvm/utils/gn/secondary/llvm/version.gni))

Composable kernel may also need special attention as some reorganization has happened. The existing parts logic also currently doesn't quite line up with cmake expectations. `broken = !finalAttrs.passthru.anyGfx9Target` protects builds from complaining about missing files not in the list of targets.

Not all libraries in rocmPackages are part of theRock. In particular aotriton has it's own release [cadence](https://github.com/ROCm/aotriton/releases) associated with torch rather than rocm.
