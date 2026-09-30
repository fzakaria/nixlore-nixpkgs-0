From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpkgconf: 2.5.1 -> 3.0.8, switch to meson; pkgconf-lite: init and use
Date: Wed, 30 Sep 2026 11:32:24 +0000
Message-ID: <567296.c5910301454@nixpkgs.nixlore.dev>
In-Reply-To: <567296@nixpkgs.nixlore.dev>
References: <567296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567296#issuecomment-5910301454
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small nit: the custom `installPhase` currently runs the build hooks:

```nix
runHook preBuild
...
runHook postBuild
```

Since this is the install phase, I think these should be `preInstall` and `postInstall` instead. The normal `buildPhase` already runs the build hooks, so the current version would invoke them twice and skip any install hooks
