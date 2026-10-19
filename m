From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages.ede: disable tests
Date: Mon, 19 Oct 2026 16:03:36 +0000
Message-ID: <572089.rc4316030523@nixpkgs.nixlore.dev>
In-Reply-To: <572089.rc4229433069@nixpkgs.nixlore.dev>
References: <572089@nixpkgs.nixlore.dev> <572089.rc4229433069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572089#discussion_r4316030523
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1728,6 +1728,9 @@ with haskellLib;
>    # Avoids infinite recursion
>    hspec-core = dontCheck super.hspec-core;
>  
> +  # https://github.com/brendanhay/ede/pull/61
> +  ede = lib.pipe super.ede [ markUnbroken dontCheck ];

I thought someone posted a workaround on a random PR (one they used for regenerating in that PR). IIRC it was written by Claude but maybe the idea was right, can't find it anymore unfortunately.
