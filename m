From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Mon, 13 Apr 2026 17:12:07 +0000
Message-ID: <488117.c4238261918@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4238261918
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@descention Good catch — `modelsPreset` should not have been removed, that was a mistake on my part when adding the backward-compat layer. I've just pushed a fix (681cadc) that restores it as a proper instance option mapped through `mkRenamedOptionModule`, so the existing `services.llama-cpp.modelsPreset` config continues to work unchanged. It's also available per-instance via `services.llama-cpp.instances.<name>.modelsPreset` for multi-instance setups.
