From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: add static platforms to `badPlatforms`
Date: Mon, 01 Jun 2026 21:36:21 +0000
Message-ID: <524621.c4596708527@nixpkgs.nixlore.dev>
In-Reply-To: <524621@nixpkgs.nixlore.dev>
References: <524621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524621#issuecomment-4596708527
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i took a look at building the static providers. adding `-DENABLE_STATIC=1` to `cmakeFlags` gets us halfway there, but that configures rdma-core to build _both_ .a and .so files. `pkgsStatic` can't build those .so's. i think somebody would have to do the work of adding a corresponding `ENABLE_SHARED` flag to the upstream build system (which we'd set to `0`) for us to have at least a proof-of-concept `pkgsStatic.rdma-core` build.
