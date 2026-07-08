From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Wed, 08 Jul 2026 14:08:47 +0000
Message-ID: <450289.c4915669036@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-4915669036
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on top of the idea of @MichailiK, here is what I came up with:
- a FOD derivation to cache the core dependencies (when xcaddy is built without plugins)
- a FOD derivation to cache the plugin dependencies (using the cache of the previous step)
- a src derivation which uses `goModules = pkgs.symlinkJoin` to expose the 2 previously populated caches and build xcaddy offline.

Here is the diff: this might be upstreamable? (LICENSE: MIT, like nixpkgs)
https://codeberg.org/oliverpool/nixpkgs-xcaddy-poc/pulls/1/files

When updating xcaddy, the `xcaddyCoreHash = "sha256-+09AQ6b6hTYerG1XW0IQqgW53CYC+xLSKdW1bY5W+L8=";` must be updated as well (the `smoke-test` package allows to check this: I don't know how this should be integrated).
