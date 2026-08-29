From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendMkDerivation: provide cumulation attribute and optimise
Date: Sat, 29 Aug 2026 00:09:18 +0000
Message-ID: <556984.rc3884817706@nixpkgs.nixlore.dev>
In-Reply-To: <556984.patch.09f1110def8d@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev> <556984.patch.09f1110def8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984#discussion_r3884817706
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -904,8 +904,10 @@ rec {
>              final:
>              let
>                previous = if isFunction fpargs then fpargs final else fpargs;
> +              background =

This doesn't need a `let` variable, it can just be in parentheses. Saves memory.
