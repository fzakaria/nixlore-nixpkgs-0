From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 21 Oct 2025 17:03:13 +0000
Message-ID: <452275.rc2449072967@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2436411019@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2436411019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2449072967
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

With your change you are increasing the transient closure size by copying the shared objects. Also what you have done is broken on darwin.
