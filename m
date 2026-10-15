From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 15 Oct 2026 08:50:42 +0000
Message-ID: <573955.rc4280948959@nixpkgs.nixlore.dev>
In-Reply-To: <573955.rc4279727541@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.rc4279727541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4280948959
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/0.101.nix b/pkgs/development/compilers/factor-lang/0.101.nix
> @@ -12,4 +12,9 @@ callPackage ./unwrapped.nix (
>      "callPackage"
>      "fetchurl"
>    ])
> -)
> +)).overrideAttrs
> +  (oA: {
> +    meta = (oA.meta or { }) // {
> +      problems.removal.message = "Package to be removed in release following 26.11";

We had this conversation last year in a Nixpkgs PR and I also checked with upstream. Old versions do not receive updates. So, in conclusion, they should be retired after a grace period.
