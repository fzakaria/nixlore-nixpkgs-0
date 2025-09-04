From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 19:20:27 +0000
Message-ID: <439255.rc2323247163@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2316732920@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2316732920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2323247163
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -90,4 +94,9 @@ let
>    ];
>  
>  in
> -tweak (builtins.removeAttrs hydraJobs blacklist)
> +tweak (
> +  (builtins.removeAttrs nixpkgsJobs blacklist)
> +  // {
> +    nixosTests.simple = nixosJobs.tests.simple;

I rewrote the commit message, hopefully that covers it better.
