From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 16 Oct 2025 15:10:25 +0000
Message-ID: <452275.rc2436411019@nixpkgs.nixlore.dev>
In-Reply-To: <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2436411019
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,67 +1,90 @@
> [...]
> -    stripRoot = false;
> -  };
> +    grammarsFarm = linkFarm "grammars" (
> +      lib.mapAttrsToList (name: grammar: {
> +        name = "${name}.so";
> +        path = "${grammar}/${name}.so";
> +      }) tree-sitter-grammars
> +    );

This should be equivalent and is simpler
```suggestion
    grammarsFarm = buildEnv {
      name = "grammars";
      paths = builtins.attrValues tree-sitter-grammars;
    };
```
