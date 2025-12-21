From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Sun, 21 Dec 2025 20:08:54 +0000
Message-ID: <473062.rc2638075274@nixpkgs.nixlore.dev>
In-Reply-To: <473062.rc2638058194@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev> <473062.rc2638058194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#discussion_r2638075274
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
> @@ -25,14 +24,13 @@ mkCoqDerivation {
>          inherit out;
>        };
>      in
> -    with versions;
> -    switch
> +    lib.switch

`lib` comes from:
- https://github.com/NixOS/nixpkgs/blob/4420c74f96435aed92863b1d3ab693f6eaf51844/pkgs/top-level/coq-packages.nix#L29
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/coq/extra-lib.nix
- https://github.com/NixOS/nixpkgs/blob/4420c74f96435aed92863b1d3ab693f6eaf51844/pkgs/build-support/rocq/extra-lib-common.nix#L197-L209
