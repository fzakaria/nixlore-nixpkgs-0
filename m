From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix darwin build by disabling MLX backends
Date: Sun, 12 Jul 2026 18:18:12 +0000
Message-ID: <529079.c4952250218@nixpkgs.nixlore.dev>
In-Reply-To: <529079@nixpkgs.nixlore.dev>
References: <529079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529079#issuecomment-4952250218
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of compiling, why not ship the precompiled binary for macOS? Obviously building from source would be better.

Another thing I could suggest is still shipping sources but with explicit invitation to disable sandboxing for this package on Darwin via 
`pkgs.ollama.overrideAttrs(old: {__noChroot = true;})` and `nix.settings.sandbox = "relaxed"` on case of building with MLX
