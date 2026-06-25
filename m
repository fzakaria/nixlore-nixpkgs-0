From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Thu, 25 Jun 2026 18:40:17 +0000
Message-ID: <534312.c4803033443@nixpkgs.nixlore.dev>
In-Reply-To: <534312@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312#issuecomment-4803033443
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might need `USE_AI` to match official binaries (and get AI masking tools)

Thanks for pointing this out. This was discussed in #534268; the AI subsystem is optional, and the default build should stay without `USE_AI` for now.

I added a `withAi ? false` package parameter so users can explicitly opt in with `darktable.override { withAi = true; }`. The opt-in build uses nixpkgs' `onnxruntime` with `ONNXRUNTIME_OFFLINE=ON`; the default build remains unchanged and still reports `AI -> DISABLED`.
