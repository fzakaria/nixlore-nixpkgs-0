From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add cudaCapabilities argument
Date: Tue, 10 Nov 2026 02:24:19 +0000
Message-ID: <515928.r5835900576@nixpkgs.nixlore.dev>
In-Reply-To: <515928@nixpkgs.nixlore.dev>
References: <515928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928#pullrequestreview-5835900576
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are far too many customizations and combinations of capabilities for a single, sane jobset.

What I would recommend instead is this: parameterize so the jobset expects cudaCapabilities as an argument, passing it to nixpkgsArgs when it is not the empty list (the default I would propose). For examples, see https://github.com/nixos-cuda/cuda-legacy/tree/8d2f7c6b27d3385f44506f5cd613510132147ce2/ci.

The caller/CI system has a separate jobset declaration for Jetson devices specifically, re-using the entirety of the expression.
