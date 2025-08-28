From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkDerivation: delay stdenv.cc checks
Date: Thu, 28 Aug 2025 11:27:41 +0000
Message-ID: <437867.rc2307115495@nixpkgs.nixlore.dev>
In-Reply-To: <437867.rc2307094189@nixpkgs.nixlore.dev>
References: <437867@nixpkgs.nixlore.dev> <437867.rc2307094189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437867#discussion_r2307115495
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
> @@ -77,6 +86,13 @@ lib.makeOverridable (
>  
>          # don't set filesystem flags that require root
>          NO_FSCHG = "yes";
> +
> +        HAVE_LLVM = lib.optionalString stdenv'.cc.isClang or false (

I don't really like adding extra parens — I'd rather somebody be surprised and learn something about how Nix works that will help them in future, especially since there's not really any other plausible reading in this case.
