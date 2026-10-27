From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libcublas: use CUDA's stubs and pkg-config file for patch releases
Date: Tue, 27 Oct 2026 20:02:10 +0000
Message-ID: <579755.r5673512941@nixpkgs.nixlore.dev>
In-Reply-To: <579755@nixpkgs.nixlore.dev>
References: <579755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579755#pullrequestreview-5673512941
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is fundamentally the wrong approach:

1. There is no guarantee they are just patch releases
2. We cannot assume the stubs/pkgconfig match whatever the cuBLAS team releases and so we must generate them
3. Copying them requires downloading *another* whole copy of libcublas

Generating pkgconfig and stubs is something we might need to do more frequently given more teams cutting their own releases. I'm all for generalizing the functionality, but trying to just copy from other releases is the wrong approach.
