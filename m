From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.7.0 -> 2.8.0
Date: Mon, 21 Jul 2025 08:29:54 +0000
Message-ID: <426328.c3095719716@nixpkgs.nixlore.dev>
In-Reply-To: <426328@nixpkgs.nixlore.dev>
References: <426328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426328#issuecomment-3095719716
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remove pytest-xdist from nativeCheckInputs in python3Packages.fenics-dolfinx.
python3Packages.fenics-dolfinx uses JIT to run programs compiled from C sources, which may have name collisions during parallel testing. This can lead to failures when using pytest-xdist. (possible failure with high NUM_PROCS)
