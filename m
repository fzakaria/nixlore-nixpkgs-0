From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Tue, 03 Feb 2026 16:58:30 +0000
Message-ID: <484006.c3842498132@nixpkgs.nixlore.dev>
In-Reply-To: <484006@nixpkgs.nixlore.dev>
References: <484006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006#issuecomment-3842498132
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The amdgpu module already puts rocmPackages.clr, pkgs.rocmPackages.clr.icd into hardware.graphics.extraPackages. perhaps instead of an overlay, we could have it insert the arch-specific pkgs subset (e.g. rocmPackages.gfx1102.clr[.icd])?

Doesn't do anything for most usages of rocmPackages. I use firefox which uses rocmPackages.onnxruntime which uses rocmPackages.migraphx which uses … and that's not via hardware.graphics / `/run/opengl-drivers` runtime binding, so that entire chain will need rebuilt if we change the ISA override. Very unfun rebuilds.

> Is there no way to do this with the current derivations? i.e. lazy link in the KDB files with a wrapper derivation? that could get us some wins in the short term.

It breaks for anything that's not a leaf package. hipblaslt per ISA + host -> hipblaslt with specific ISAs linked -> hipblas, torch, host code all need rebuilt. kpack solves this by providing a way to runtime bind the ISA specific code and do host code once.
