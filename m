From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "tree-sitter-grammars.tree-sitter-regex: 0.25.0 -> 1.0.0" (revert the confusing downgrade)
Date: Mon, 24 Aug 2026 12:04:30 +0000
Message-ID: <556046.rc3843268296@nixpkgs.nixlore.dev>
In-Reply-To: <556046.patch.25492ec67eee@nixpkgs.nixlore.dev>
References: <556046@nixpkgs.nixlore.dev> <556046.patch.25492ec67eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556046#discussion_r3843268296
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
> @@ -2300,9 +2300,13 @@
> [...]
>  
>    regex = {
> -    version = "1.0.0";
> +    # note: if you see an attempt to update tree-sitter-regex to version 1.0.0,
> +    # check https://github.com/tree-sitter/tree-sitter-regex/tags if is actually
> +    # a recent version.  After v1.0.0, tree-sitter-regex confusingly released
> +    # v0.20.0, v0.21.0, etc.
> +    version = "0.25.0";

```suggestion
    # Note: if you see an attempt to update tree-sitter-regex to version 1.0.0,
    # check if https://github.com/tree-sitter/tree-sitter-regex/tags is actually
    # a recent version. After v1.0.0, tree-sitter-regex confusingly released
    # v0.20.0, v0.21.0, etc.
    version = "0.25.0";
```
