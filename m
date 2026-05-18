From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Mon, 18 May 2026 22:49:40 +0000
Message-ID: <517630.rc3262642900@nixpkgs.nixlore.dev>
In-Reply-To: <517630.rc3207301088@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev> <517630.rc3207301088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3262642900
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/qhs-0.4.1-ghc-9.10.patch b/pkgs/development/haskell-modules/patches/qhs-0.4.1-ghc-9.10.patch
> @@ -0,0 +1,31 @@
> [...]
> +@@ -38 +38 @@ library qhs-lib
> +-                      , containers >= 0.6 && < 0.7
> ++                      , containers >= 0.6 && < 0.8
> +@@ -65,2 +65,2 @@ test-suite spec
> +-                      , containers >= 0.6 && < 0.7
> +-                      , extra >= 1.7 && < 1.8
> ++                      , containers >= 0.6 && < 0.8
> ++                      , extra >= 1.7 && < 1.9

Because you generally do want to limit the impact of your changes when fixing something.


`doJailbreak` is clearly marked a [footgun](https://github.com/NixOS/nixpkgs/blob/96771b0362a4d3959810fb7081fd064d3bb30a06/pkgs/development/haskell-modules/lib/compose.nix#L107-L111) by its authors, so unless a foot is itching for it, I would not shoot :)
