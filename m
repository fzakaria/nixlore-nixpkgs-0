From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 9967 -> 10069
Date: Fri, 24 Jul 2026 20:57:35 +0000
Message-ID: <543759.c5074340664@nixpkgs.nixlore.dev>
In-Reply-To: <543759@nixpkgs.nixlore.dev>
References: <543759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543759#issuecomment-5074340664
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/532778 introduces a sanity check the current version attribute fails to pass. The upstream version in `pyproject.toml` is `0.19.0` (see https://github.com/ggml-org/llama.cpp/blob/master/gguf-py/pyproject.toml#L3). The derivation uses the parent repo release version scheme `10069`. A brief look upstream shows `0.19.0` is lagging ~2 months the changes included in the `10069` version in this PR.

The solution looks to be adding `unstable-` as a prefix to the version attribute of this package to match the expectations of the new sanity check.
