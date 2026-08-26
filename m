From: "ithinuel" <ithinuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.docling-core: 2.73.0 -> 2.90.0
Date: Wed, 26 Aug 2026 07:38:11 +0000
Message-ID: <549079.c5422131199@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079#issuecomment-5422131199
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

the attribute `cpu` was removed from `optional-dependencies` but a reference to it was preserved in `lib.optionals withCPU finalAttrs.passthru.optional-dependencies.cpu;` (line 108).

This causes a failure when using:
```nix
pkgs.docling-serve.override {
  withCPU = true;
}
```
