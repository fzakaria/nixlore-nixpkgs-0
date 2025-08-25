From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: use system onnxruntime, make profiling phase cheaper, prune patches
Date: Mon, 25 Aug 2025 20:11:05 +0000
Message-ID: <436667.c3221596322@nixpkgs.nixlore.dev>
In-Reply-To: <436667@nixpkgs.nixlore.dev>
References: <436667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436667#issuecomment-3221596322
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks `firefox` on loongarch64-linux, as `cpuinfo`, a dependency of `onnxruntime` in Nixpkgs, does not build. According to https://github.com/pytorch/cpuinfo `cpuinfo` also only claims x86 and aarch support. Should we add a guard to avoid breaking builds on other architectures?
