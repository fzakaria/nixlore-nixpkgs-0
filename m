From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Wed, 30 Jul 2025 00:17:26 +0000
Message-ID: <426636.c3134461656@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3134461656
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very interesting and weird that apparently somehow `node_modules` and `$STORE_PATH` is linked

> Not remove the node_modules folder (find -name 'node_modules' -type d -exec rm -rf {} \; || true)

So removing this line fixes the issue for `renovate`, what about another package like `zipline` which still fails with [the same error](https://hydra.nixos.org/build/303481246/nixlog/1), but doesn't have code that removes `node_modules`?
