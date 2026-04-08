From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Wed, 08 Apr 2026 13:09:41 +0000
Message-ID: <506952.c4206460895@nixpkgs.nixlore.dev>
In-Reply-To: <506952@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#issuecomment-4206460895
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue that it's the same as with any other NixOS package - we should prefer building from source if it's possible.
Otherwise I guess you should mark it in `meta.sourceProvenance` as [obfuscatedCode](https://github.com/NixOS/nixpkgs/blob/c7e63010c7214f98fe1d666a2919220a72639285/lib/source-types.nix#L21) because it contains [minified js code](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/public/bundle.js). [The manual](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance) mentions this situation, though it doesn't clearly says what to do with minified js.
