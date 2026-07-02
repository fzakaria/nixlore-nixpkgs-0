From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Thu, 02 Jul 2026 08:25:41 +0000
Message-ID: <537433.c4863714837@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-4863714837
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more wrinkle that should at least be thought about before merging: making sure `NIX_LDFLAGS` always gets applied the correct amount of times. If a wrapped wasm-component-ld invokes a wrapped wasm-ld, flags might get duplicated. The right thing is probably wrapped wasm-component-ld invoking an unwrapped wasm-ld, so that you can set flags specific to wasm-component-ld in `NIX_LDFLAGS`.
