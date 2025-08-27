From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Wed, 27 Aug 2025 19:37:07 +0000
Message-ID: <437137.c3229512965@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#issuecomment-3229512965
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message says:

```
* Missing (or bad) C library: LLVM-21git
```

The only reference to that, that I can see is in `hackage-packages.nix`. But there, it's just a function arg that's set to `null` and passed in a list - none of that name should persist outside that expression.

So.. I'm confused where that comes from, how it sneaks into the build.

Unless... something is inspecting the function args of that expression somehow?
