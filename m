From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 21 Oct 2025 09:17:04 +0000
Message-ID: <452275.rc2447425090@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2436411019@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2436411019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2447425090
X-GitHub-Login: aciceri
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

I've tried `buildEnv` as you suggest and it worked. However I went back to `runCommand` because at the end I chose to try to keep the number of derivations low. Just doing `cp` wasn't enough by the way, I also had to use `removeReferencesTo`.

I'm marking the conversation as resolved, feel free to re-open it if you don't agree. (I also liked `buildEnv` because it's very Nix idiomatic but keeping the closure small is the priority IMO).
