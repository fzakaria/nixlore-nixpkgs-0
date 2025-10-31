From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Fri, 31 Oct 2025 22:19:12 +0000
Message-ID: <457185.c3475060108@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3475060108
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the prophecy has come to pass. IIRC, Rust added per‐target flags for whether to use the C compiler built‐ins; we could presumably turn them off solely for the WASM targets (and solely when they’re not already the `hostPlatform`). This may have some compatibility hazard – AIUI they are only used by C code, but there was some use case like compiling SQLite to WASM to embed in a Rust application – but should be easy. The other alternatives I can see are to pull in an unwrapped Clang to build the built‐ins, or to give up on bundling WASM cross into our main Rust package.
