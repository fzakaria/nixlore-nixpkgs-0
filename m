From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.7.0 -> 2.8.0
Date: Mon, 21 Jul 2025 08:13:44 +0000
Message-ID: <426328.c3095678986@nixpkgs.nixlore.dev>
In-Reply-To: <426328@nixpkgs.nixlore.dev>
References: <426328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426328#issuecomment-3095678986
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for letting run the builds. I tried to reproduce the first failure on my linux x86 64bit machine with `nix-build -A beets` and this runs through. Do you have any advice on how to reproduce the test errors? 

Looking into the error messages in a bit more detail:

- beets, beets-unstable and python312Packages.fenics-dolfinx seem to have a timeout error in your build. It runs through on my machine. Have you experienced something like this before? Is there anything I can do on my end to fix it?
- python312Packages.fenics-basicx (dependency of fenics-dolphinx) spins up a ton a parallel processes during the test phase - many more than my system has. I will push a patch for this in a second.
- I can build python312Packages.kserve locally. Do you have any idea what I could do to reproduce the failure?

(Edit: fenics-dolfinx -> fenics-basix)
