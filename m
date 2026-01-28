From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Wed, 28 Jan 2026 16:59:59 +0000
Message-ID: <484571.c3812572858@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3812572858
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes basic pkgsStatic on darwin, which works fine. Doing TemplateHaskell on darwin *in the sandbox* is still not working, but that's for later. We'll just need to allow local networking, I guess - it errors with:
```
iserv-proxy: Uncaught exception ghc-internal:GHC.Internal.IO.Exception.IOException:

Network.Socket.connect: <socket: 12>: permission denied (Operation not permitted)
```
