From: "aster-void" <aster-void@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 22:31:41 +0000
Message-ID: <482591.c3787071437@nixpkgs.nixlore.dev>
In-Reply-To: <482591@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#issuecomment-3787071437
X-GitHub-Login: aster-void
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use claude-code bun in nix-darwin and nixos, then I found claude code in bun runtime has more bugs than npm. Such as:
> 
> * Invalid DNS
> * TypeError: failed to initialize Segmenter, at /$bunfs/root/claude:591:41297
> 
> And so on. This change will break many users.
> 
> Also it don't use bun runtime built by nix, so some patch won't work such as `pkgs/development/libraries/openssl/3.0/nix-ssl-cert-file.patch`. And some of [services for llm eval](https://github.com/laude-institute/harbor) (no cacert at docker image) depend on this feature.

I think being officially recommended is more important than having less bugs, but it's a valid concern that we cannot apply patches to the binary.

Maybe we should keep the npm version as claude-code-npm.
