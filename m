From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-manual-7.3
Date: Sun, 25 Oct 2026 11:57:19 +0000
Message-ID: <577968.c6397331744@nixpkgs.nixlore.dev>
In-Reply-To: <577968@nixpkgs.nixlore.dev>
References: <577968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577968#issuecomment-6397331744
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `srctree` the same as the builder's `$src`, i.e. the Kernel repository root? Then probably
```nix
stdenv.mkDerivation (finalAttrs: {
/* … snip … */
  env.srctree = finalAttrs.src;
/* … snip … */
})
```
is the Nix way.
