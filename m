From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: use finalAttrs.src in passthru.doc
Date: Fri, 20 Mar 2026 17:24:13 +0000
Message-ID: <500741.c4099738380@nixpkgs.nixlore.dev>
In-Reply-To: <500741@nixpkgs.nixlore.dev>
References: <500741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500741#issuecomment-4099738380
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt the backstory is that we ran into this in [nixpkgs-python](https://github.com/cachix/nixpkgs-python/). We overrideAttrs the `src` directly (different url), but also ended up passing the new `hash` as an argument. The new hash broke the `doc` derivation, which led us to add another nested overrideAttrs.

I'm not familiar with the story behind the `doc` derivation, but it seems reasonable to me that it should use the same `src` as the main python derivation.
