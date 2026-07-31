From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix evaluation error
Date: Fri, 31 Jul 2026 03:02:24 +0000
Message-ID: <547420.rc3687748990@nixpkgs.nixlore.dev>
In-Reply-To: <547420.rc3684005285@nixpkgs.nixlore.dev>
References: <547420@nixpkgs.nixlore.dev> <547420.rc3684005285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547420#discussion_r3687748990
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
> @@ -82,7 +82,7 @@ let
>  
>    removeTreesitterPrefix = lib.strings.removePrefix "tree-sitter-";
>    removeGrammarSuffix = lib.strings.removeSuffix "-grammar";
> -  replaceHyphens = lib.strings.replaceStrings [ "-" ] "_";
> +  replaceHyphens = lib.strings.replaceStrings [ "-" ] [ "_" ];

I'd like to merge this as-is to fix the bug. We can worry about this kind of nit once it's fixed.
