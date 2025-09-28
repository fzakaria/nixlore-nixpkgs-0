From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp3,ngtcp2: fix static build
Date: Sun, 28 Sep 2025 05:40:41 +0000
Message-ID: <445602.c3342335199@nixpkgs.nixlore.dev>
In-Reply-To: <445602@nixpkgs.nixlore.dev>
References: <445602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445602#issuecomment-3342335199
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: I wonder, wouldn't it be easier to write the flags like this?
```nix
(lib.cmakeBool "ENABLE_STATIC_LIB" stdenv.hostPlatform.isStatic)
(lib.cmakeBool "ENABLE_SHARED_LIB" (!stdenv.hostPlatform.isStatic))
```
