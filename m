From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Sat, 28 Feb 2026 11:43:35 +0000
Message-ID: <487987.c3977050678@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3977050678
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I tried building full flash-attn for ROCm but the build time is unbelievably long. Just using triton might be a good idea for now

I think the ROCm attention backends only supports the ck version? It's not clear to me, but attempting to specify the attention backend as `FLASH_ATTN` fails with an error telling me it isn't supported on ROCm. I think vLLM broadly just selects the most efficient attention backend available anyway.
