From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Thu, 21 Aug 2025 21:17:14 +0000
Message-ID: <435535.rc2292154970@nixpkgs.nixlore.dev>
In-Reply-To: <435535.patch.c1b06db57b31@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.patch.c1b06db57b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2292154970
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -140,6 +140,8 @@ let
>          env = {
>            inherit evalSystem chunkSize;
>          };
> +        __structuredAttrs = true;
> +        unsafeDiscardReferences.out = true;

Why's this needed _now_?
