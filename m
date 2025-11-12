From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Wed, 12 Nov 2025 13:41:01 +0000
Message-ID: <457313.c3522003595@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#issuecomment-3522003595
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just came to me that I expose `fetchgit.getRevWithTag` in #456751 , which inherently won't survive function composition of any kind (unless re-attached manually). The `<function>.override`-based overriding surely handles this better.

For the choice of `override` arguments, I still lean toward `config` for global default, but the design decision is up to @philiptaron.
