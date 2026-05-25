From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.git
Date: Mon, 25 May 2026 16:33:04 +0000
Message-ID: <523378.c4535733726@nixpkgs.nixlore.dev>
In-Reply-To: <523378@nixpkgs.nixlore.dev>
References: <523378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523378#issuecomment-4535733726
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the diagnosis.

> It looks like this is as simple missing build-time dependency, but I'm unsure what the correct fix looks like. I'm not likely to be able to investigate this one much further in the near future.

I have been able to cross-compile successfully by adding the following to the derivation.

```nix
depsBuildBuild = [ buildPackages.stdenv.cc ];
```
