From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 22:09:42 +0000
Message-ID: <426211.c3085671825@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3085671825
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe you or they could say more about the cases that led to this PR? Is there a derivation (whether in nixpkgs or not) that uses env as non-attrs?

There was a bug in [one of llama.cpp's nix file](https://github.com/ggml-org/llama.cpp/blob/cb887f1bc1001c92f7b4a595b9014f3a454a07ab/.devops/nix/package.nix#L200-L203) spotted by @amozeo, where they use `lib.optionals` to optionally set the value of `env` to an attrset. If the condition was true, it would work fine and pass the attrset, but if it was false, it would set it to an empty list. This very likely was unintentional, but it got me to look at stdenv and found that there was some regression.

I do think that making `env` throw when not an attrset makes sense, but didn't think that I had enough knowledge to make that decision, so opened this PR instead.
