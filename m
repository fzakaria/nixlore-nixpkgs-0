From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Mon, 23 Feb 2026 00:34:47 +0000
Message-ID: <487987.c3942013252@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3942013252
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, vllm-flash-attn source dir is set for the CUDA build, but no flash-attn is provided for the ROCm build... Why does it call it "upstream flash-attn" though? ~~Will have to see if it's expecting the vllm fork or the fully upstream version~~
edit: [docs](https://docs.vllm.ai/en/stable/getting_started/installation/gpu/?h=rocm#build-wheel-from-source) specifically call out that [upstream flash-attn](https://github.com/Dao-AILab/flash-attention) is required. We'll have to maintain a separate flash-attn pin for ROCm, then.
