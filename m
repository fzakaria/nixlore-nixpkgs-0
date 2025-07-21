From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.7.0 -> 2.8.0
Date: Mon, 21 Jul 2025 09:05:01 +0000
Message-ID: <426328.c3095813803@nixpkgs.nixlore.dev>
In-Reply-To: <426328@nixpkgs.nixlore.dev>
References: <426328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426328#issuecomment-3095813803
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just remove pytest-xdist from nativeCheckInputs in python3Packages.fenics-dolfinx. python3Packages.fenics-dolfinx uses JIT to run programs compiled from C sources, which may have name collisions during parallel testing. This can lead to failures when using pytest-xdist. (possible failure with high NUM_PROCS)

Thanks for your reply. Fully agree regarding fenics-dolinx. My comment above was slightly wrong - actually I did not mean dolinx but rather fenics-basix. There I actually believe that the issue are the blas/lapack threads and not the jit compilation: https://github.com/NixOS/nixpkgs/pull/426328/commits/977e70d7f3e233f727f8169704d1ee7d2688cac2

Would you be fine with this change?
