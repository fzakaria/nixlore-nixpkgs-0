From: "akshaymankar" <akshaymankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages.ede: disable tests
Date: Fri, 09 Oct 2026 13:08:22 +0000
Message-ID: <572089.rc4230418332@nixpkgs.nixlore.dev>
In-Reply-To: <572089.rc4229433069@nixpkgs.nixlore.dev>
References: <572089@nixpkgs.nixlore.dev> <572089.rc4229433069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572089#discussion_r4230418332
X-GitHub-Login: akshaymankar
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

Done. The diff is bigger than expected, but I guess that is because the script hasn't been run in a while.
