From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sbv: fix broken; disable tests
Date: Sun, 22 Feb 2026 17:05:20 +0000
Message-ID: <492320.rc2838264667@nixpkgs.nixlore.dev>
In-Reply-To: <492320.patch.07955454c87a@nixpkgs.nixlore.dev>
References: <492320@nixpkgs.nixlore.dev> <492320.patch.07955454c87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492320#discussion_r2838264667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1046,6 +1046,7 @@ with haskellLib;
>    rethinkdb = dontCheck super.rethinkdb;
>    Rlang-QQ = dontCheck super.Rlang-QQ;
>    sai-shape-syb = dontCheck super.sai-shape-syb;
> +  sbv = dontCheck super.sbv; # https://hydra.nixos.org/build/233210414 at 2023-09-02

This should link to the upstream comment recommending to disable the tests, not to the build failure.

Also, it'd be good to extend that code comment here with the actual reason for disabling them, so people can just read this in one go and don't have to click a link first to get there.

(this is actually a requirement in the contribution guidelines, stating "special packaging choices" clearly - disabling the tests is one of these special choices)
