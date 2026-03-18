From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Wed, 18 Mar 2026 19:49:45 +0000
Message-ID: <485846.rc2955849165@nixpkgs.nixlore.dev>
In-Reply-To: <485846.patch.f13e4693c6e4@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.patch.f13e4693c6e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2955849165
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -168,6 +168,7 @@ in
>  rec {
>    inherit pkgs fmt;
>    codeownersValidator = pkgs.callPackage ./codeowners-validator { };
> +  typecheck-ci-scripts = pkgs.callPackage ./github-script { };

If doing https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2955825905, this would become an inherit:


```suggestion
  inherit (pkgs.callPackage ./github-script { })
    typecheck-ci-scripts
    ;
```
