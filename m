From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix evaluation error
Date: Thu, 30 Jul 2026 15:27:54 +0000
Message-ID: <547420.rc3684005285@nixpkgs.nixlore.dev>
In-Reply-To: <547420.patch.1170af5687be@nixpkgs.nixlore.dev>
References: <547420@nixpkgs.nixlore.dev> <547420.patch.1170af5687be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547420#discussion_r3684005285
X-GitHub-Login: SuperSandro2000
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

```suggestion
  replaceHyphens = lib.replaceString "-" "_";
```
